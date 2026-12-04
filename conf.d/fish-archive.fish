alias compress _fish_archive_compress
alias extract _fish_archive_extract

function _fish_archive_uninstall --on-event fish-archive_uninstall
    functions --erase compress extract
end
