# Compress files into various archive formats
# Usage: compress <path>                    -> <path>.tar.gz
#        compress <path> <path>...          -> archive.tar
#        compress <archive> <path>...       -> <archive>, format chosen by extension
# Returns: 0 on success, 1 on error
function _fish_archive_compress
    if test (count $argv) -lt 1
        echo "Usage: compress [output_archive] <files...>"
        return 1
    end

    set -l archive_pattern '\.(tar|tar\.(bz2|bz|gz|xz|Z|zst|lzma|zma|lz|lz4|lzo)|tbz2|tbz|tgz|txz|taz|tzst|tlz|7z|zip|xpi|jar|gz|bz2|bz|xz|lz4|lzma|Z|zst|zz)$'

    set -l output
    set -l files $argv

    # With two or more arguments, a first argument named like an archive is the output
    if test (count $argv) -gt 1; and string match -qr -- $archive_pattern $argv[1]
        set output $argv[1]
        set files $argv[2..-1]
    end

    set -l failure false
    for file in $files
        if not test -e $file
            echo "File not found: $file"
            set failure true
        end
    end

    if $failure
        return 1
    end

    if test -z "$output"
        if test (count $files) -eq 1
            set output (string trim --right --chars=/ -- $files[1]).tar.gz
        else
            set output archive.tar
        end
    end

    # Never overwrite or silently add to an existing file
    if test -e $output
        echo "File already exists: $output"
        return 1
    end

    # Detect tar command
    set -l tar tar
    if command -q gtar
        set tar gtar
    end

    # Single-file compressors write to standard output
    set -l stream

    # Detect compression format from output filename extension
    switch $output
        case '*.tar.bz2' '*.tbz2' '*.tar.bz' '*.tbz'
            $tar -cjf $output $files

        case '*.tar.gz' '*.tgz'
            $tar -czf $output $files

        case '*.tar.xz' '*.txz'
            $tar -cJf $output $files

        case '*.tar.Z' '*.taz'
            $tar -cZf $output $files

        case '*.tar.zst' '*.tzst'
            $tar --zstd -cf $output $files

        case '*.tar.lzma' '*.tar.zma' '*.tlz'
            $tar --lzma -cf $output $files

        case '*.tar.lz'
            $tar --lzip -cf $output $files

        case '*.tar.lz4'
            $tar --use-compress-program=lz4 -cf $output $files

        case '*.tar.lzo'
            $tar --lzop -cf $output $files

        case '*.tar'
            $tar -cf $output $files

        case '*.7z'
            7z a $output $files

        case '*.zip' '*.xpi' '*.jar'
            zip -r $output $files

        case '*.gz'
            set stream gzip -c

        case '*.bz2' '*.bz'
            set stream bzip2 -c

        case '*.xz'
            set stream xz -c

        case '*.lz4'
            set stream lz4 -c

        case '*.lzma'
            set stream lzma -c

        case '*.Z'
            # `command` skips this plugin's own `compress` alias
            set stream command compress -c

        case '*.zst'
            set stream zstd -c

        case '*.zz'
            set stream pigz -z -c

        case '*'
            echo "Unsupported archive format: $output"
            return 1
    end

    # $status still belongs to the archiver run inside the switch
    set -l code $status
    if not set -q stream[1]
        return $code
    end

    if test (count $files) -ne 1; or test -d $files[1]
        echo "$output can only hold a single file"
        return 1
    end

    if test $stream[1] = command
        command $stream[2..-1] $files[1] >$output
    else
        $stream[1] $stream[2..-1] $files[1] >$output
    end

    set code $status
    if test $code -ne 0
        command rm -f -- $output
    end
    return $code
end
