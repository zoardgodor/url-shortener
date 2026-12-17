#!/usr/bin/env -S fish
if not type -q curl
read -P "curl is not installed. Do you want to install it? (y/n) " yn
if test "$yn" = "y"
    if type -q brew
        brew install curl
        set brew 1
        set inst 1
    end
    if type -q apt
        if test "$brew" != 1
        sudo apt update && sudo apt install curl
        set inst 1
        end
    end
    if type -q dnf
        if test "$brew" != 1
        sudo dnf install curl
        set inst 1
        end
    end
    if type -q pacman
        if test "$brew" != 1
        sudo pacman -S curl
        set inst 1
        end
    end
    if test "$inst" != 1
        echo "Could not install curl. Please install it manually."
        exit
    end
else
    echo "Please install curl manually"
    exit
end
end
if test -z "$argv[1]"


read -P "Enter the URL you want to shorten: " url
if test -z "$url"
    echo "No URL entered"
    exit
end

read -P "Custom name (leave blank for random) (if you enter e.g. 'something123', the shortened URL will be https://is.gd/something123): " custom
if not test -z "$custom"
    set short (curl -s --get --data-urlencode "format=simple" --data-urlencode "url=$url" --data-urlencode "shorturl=$custom" "https://is.gd/create.php")
else
    set short (curl -s --get --data-urlencode "format=simple" --data-urlencode "url=$url" "https://is.gd/create.php")
end

if test -z "$short"
echo "Error shortening URL"
exit
end

if not string match -qr '^https?://' -- "$short"
echo "Error shortening URL: $short"
exit
end

echo "Shortened URL: $short"

else
    switch $argv[1]
        case "--help" "-h"
            echo "Normal usage: fish urls.fish"
            echo "--url, -u: Instantly shorten a URL (USAGE: fish urls.fish --url https://example.com)"
            echo "--help, -h: Show this help message"
            echo "--qr, -q: Same as fish urls.fish but also generates a QR code for the shortened URL (Usage: fish urls.fish --qr https://example.com) (requires qrencode to be installed)"
        case "--url" "-u"
            if test -z "$argv[2]"
                echo "No URL provided"
                exit
            end
            set url $argv[2]
            set short (curl -s --get --data-urlencode "format=simple" --data-urlencode "url=$url" "https://is.gd/create.php")
            if test -z "$short"
                echo "Error shortening URL"
                exit
            end
            if not string match -qr '^https?://' -- "$short"
                echo "Error shortening URL: $short"
                exit
            end
            echo "Shortened URL: $short"
        case "--qr" "-q"
            if not type -q qrencode
                read -P "qrencode is not installed. Do you want to install it? (y/n) " yn
                if test "$yn" = "y"
                    if type -q brew
                        brew install qrencode
                        set brew 1
                        set inst 1
                    end
                    if type -q apt
                        if test "$brew" != 1
                        sudo apt update && sudo apt install qrencode
                        set inst 1
                        end
                    end
                    if type -q dnf
                        if test "$brew" != 1
                        sudo dnf install qrencode
                        set inst 1
                        end
                    end
                    if type -q pacman
                        if test "$brew" != 1
                        sudo pacman -S qrencode
                        set inst 1
                        end
                    end
                    if test "$inst" != 1
                        echo "Could not install qrencode. Please install it manually."
                        exit
                    end
                else
                    echo "Please install qrencode manually"
                    exit
                end
            end
            read -P "Enter the URL you want to shorten: " url
            if test -z "$url"
                echo "No URL entered"
                exit
            end
            read -P "Custom name (leave blank for random) (if you enter e.g. 'something123', the shortened URL will be https://is.gd/something123): " custom
            if not test -z "$custom"
                set short (curl -s --get --data-urlencode "format=simple" --data-urlencode "url=$url" --data-urlencode "shorturl=$custom" "https://is.gd/create.php")
            else
                set short (curl -s --get --data-urlencode "format=simple" --data-urlencode "url=$url" "https://is.gd/create.php")
            end
            if test -z "$short"
                echo "Error shortening URL"
                exit
            end
            if not string match -qr '^https?://' -- "$short"
                echo "Error shortening URL: $short"
                exit
            end
            echo "Shortened URL: $short"
            qrencode -o shortened-url.png "$short"
            echo "QR code saved as shortened-url.png"
        case "*"
            echo "Unknown option: $argv[1]"
            echo "Use --help or -h for help"
            exit
    end
end