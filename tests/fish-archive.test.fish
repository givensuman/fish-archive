set -g root (path resolve (status dirname)/..)
set -g tmp (mktemp -d)
set -gx TERM xterm
mkdir -p $tmp/bin $tmp/home $tmp/work

set -gx PATH $tmp/bin $PATH

# Run a script in a fresh interactive shell that has loaded the plugin
function run
    env HOME=$tmp/home root=$root tmp=$tmp fish --no-config --interactive -c "
        set -p fish_function_path \$root/functions
        cd \$tmp/work
        source \$root/conf.d/fish-archive.fish
        $argv" 2>&1
end


@test "extract reports a missing file" "$(run 'extract nope.zip')" = "File not found: nope.zip"
@test "compress names a single input after it" "$(run 'echo a >one; compress one >/dev/null; and test -f one.tar.gz; and echo yes')" = yes
@test "compress bundles several inputs into archive.tar" "$(run 'echo a >a; echo b >b; compress a b; and test -f archive.tar; and echo yes')" = yes
@test "compress honours an output name" "$(run 'mkdir -p dir; compress out.tgz dir; and test -f out.tgz; and echo yes')" = yes
@test "compress refuses to overwrite" "$(run 'echo a >keep; echo b >taken.zip; compress taken.zip keep')" = "File already exists: taken.zip"
@test "compress .Z calls the system compress, not itself" "$(printf '#!/bin/sh\necho compressed\n' >$tmp/bin/compress; chmod +x $tmp/bin/compress; run 'echo a >z; compress z.Z z; cat z.Z')" = compressed

@test "completions are named after the commands" -f $root/completions/compress.fish -a -f $root/completions/extract.fish
@test "an update event leaves the plugin loaded" "$(run 'emit fish-archive_update; functions -q extract; and echo yes')" = yes
@test "uninstall removes what the plugin defined" "$(run 'emit fish-archive_uninstall; for f in compress extract; functions -q $f; and echo $f; end' | string join ' ')" = ""

command rm -rf -- $tmp
