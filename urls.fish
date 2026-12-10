#!/usr/bin/env fish

if not type -q curl
read -P "curl is not installed. Do you want to install it? (y/n) " yn
if test "$yn" = "y"
    if type -q brew
        brew install curl
        set brew 1
        set inst 1
    end
    if type -q apt
        if not "$brew" = 1
        sudo apt update && sudo apt install curl
        set inst 1
        end
    end
    if type -q dnf
        if not "$brew" = 1
        sudo dnf install curl
        set inst 1
        end
    end
    if type -q pacman
        if not "$brew" = 1
        sudo pacman -S curl
        set inst 1
        end
    end
    if not "$inst" = 1
        echo "Could not install curl. Please install it manually."
        exit
    end
else
    echo "Please install curl manually"
    exit
end
end

read -P "Enter the URL you want to shorten: " url
if test -z "$url"
    echo "No URL entered"
    exit
end

set short (curl -s --get --data-urlencode "format=simple" --data-urlencode "url=$url" "https://is.gd/create.php")

if test -z "$short"
echo "Error shortening URL"
exit
end

echo "Shortened URL: $short"