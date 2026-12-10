#!/usr/bin/env fish

if not type -q curl
read -P "curl is not installed. Do you want to install it? (y/n) " yn
if test "$yn" = "y"
    if type -q brew
        brew install curl
        set brew 1
    end
    if type -q apt
        if not "$brew" = 1
        sudo apt update && sudo apt install curl
        end
    end
    if type -q dnf
        if not "$brew" = 1
        sudo dnf install curl
        end
    end
    if type -q pacman
        if not "$brew" = 1
        sudo pacman -S curl
        end
    end
exit
end

read -P "Enter the URL you want to shorten: " url
if test -z "$url"
    echo "No URL provided. Exiting."
    exit
end
