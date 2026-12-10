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

First, you need to enter a valid URL. The script will give you a shortened url (like this: https://is.gd/WVZvnI) that will take you to the URL you entered.

## About:
This script is written by Zoárd Gódor