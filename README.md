# url-shortener
A URL shortener written in fish that uses the is.gd API.

## You need fish and curl to use this script

Debian:
```bash
sudo apt install fish curl
```

Fedora:
```bash
sudo dnf install fish curl
```

Arch:
```bash
sudo pacman -S fish curl
```

## Usage:

Make it executable:

```bash
chmod +x urls.fish
```

Execute:
```bash
fish urls.fish
```

First, you need to enter a valid URL.

After that, you can enter a custom name. (leave blank for random) (if you enter e.g. 'something123', the shortened URL will be https://is.gd/something123)

The script will give you a shortened url (like this: https://is.gd/WVZvnI) that will take you to the URL you entered.

## Run options:

*--url, -u*

Usage: fish urls.fish --url [url]

This creates a shortened URL.

*--help, -h*

Show the help message

*--qr, -q*

Same as fish urls.fish but also generates a QR code for the shortened URL (Usage: fish urls.fish --qr https://example.com) (requires qrencode to be installed)

Installing qrencode:

Debian:
```bash
sudo apt update && sudo apt install qrencode
```

Fedora:
```bash
sudo dnf install qrencode
```

Arch
```bash
sudo pacman -S qrencode
```

The .png file containing the QR code is saved to the location where the script is run.

## About:
This script is written by Zoárd Gódor