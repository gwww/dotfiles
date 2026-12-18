function _md_file
    curl -fsSL $argv[1] | pandoc -f markdown -t plain | less
end

function _releases_page
    open $argv[1]
end

function ch2 --description 'Display the changelog for the named argument'
    if test (count $argv) -lt 1
        echo "Usage: ch <program>"
        return 1
    end

    set -l tool $argv[1]

    if test "$tool" = "git"
        if test -z "$argv[2]"
            echo "Must specify version of git. e.g.: '2.43.1'"
            return 1
        end
        _md_file "https://raw.githubusercontent.com/git/git/master/Documentation/RelNotes/$argv[2].txt"
        return
    end

    set -l table \
        "age        | releases | https://github.com/FiloSottile/age/releases" \
        "bat        | md       | https://raw.githubusercontent.com/sharkdp/bat/master/CHANGELOG.md" \
        "eza        | md       | https://raw.githubusercontent.com/eza-community/eza/main/CHANGELOG.md" \
        "fd         | md       | https://raw.githubusercontent.com/sharkdp/fd/master/CHANGELOG.md" \
        "fish       | releases | https://github.com/fish-shell/fish-shell/releases" \
        "fzf        | md       | https://raw.githubusercontent.com/junegunn/fzf/master/CHANGELOG.md" \
        "git-delta  | releases | https://github.com/dandavison/delta/releases" \
        "jj         | md       | https://raw.githubusercontent.com/jj-vcs/jj/refs/heads/main/CHANGELOG.md" \
        "lazygit    | releases | https://github.com/jesseduffield/lazygit/releases" \
        "mise       | md       | https://raw.githubusercontent.com/jdx/mise/main/CHANGELOG.md" \
        "neovim     | releases | https://github.com/neovim/neovim/releases" \
        "opencode   | releases | https://github.com/anomalyco/opencode/releases" \
        "poetry     | md       | https://raw.githubusercontent.com/python-poetry/poetry/master/CHANGELOG.md" \
        "ripgrep    | md       | https://raw.githubusercontent.com/BurntSushi/ripgrep/master/CHANGELOG.md" \
        "ruff       | md       | https://raw.githubusercontent.com/astral-sh/ruff/main/CHANGELOG.md" \
        "ty         | md       | https://raw.githubusercontent.com/astral-sh/ty/main/CHANGELOG.md" \
        "uv         | md       | https://raw.githubusercontent.com/astral-sh/uv/main/CHANGELOG.md" \
        "yazi       | md       | https://raw.githubusercontent.com/sxyazi/yazi/refs/heads/main/CHANGELOG.md" \
        "zoxide     | md       | https://raw.githubusercontent.com/ajeetdsouza/zoxide/main/CHANGELOG.md"

    for row in $table
        set -l parts (string split -m 2 "|" -- $row)
        set -l name (string trim -- $parts[1])
        set -l kind (string trim -- $parts[2])
        set -l url  (string trim -- $parts[3])

        if test "$name" = "$tool"
            switch $kind
                case md
                    _md_file $url
                case releases
                    _releases_page $url
            end
            return
        end
    end

    echo "Changelog for '$tool' not supported."
    return 1
end
