From: "NotaseCretagen" <NotaseCretagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Manual: $ is used instead of # for commands that must be run as root
Date: Fri, 29 Apr 2016 05:10:14 +0000
Message-ID: <15073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15073
X-GitHub-Login: NotaseCretagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

[This part of the manual](https://nixos.org/releases/nixos/unstable/nixos-16.09pre79453.32b7b00/manual/index.html#sec-changing-config) says:

`WarningThese commands must be executed as root, so you should either run them from a root shell or by prefixing them with sudo -i.`

and yet the commands are prefixed with a `$` (without a `sudo -i`) instead of a `#`, eg.
`$ nixos-rebuild switch`
`$ nixos-rebuild boot`

I figure I must be missing something, hence why this isn't a pull request.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15073
