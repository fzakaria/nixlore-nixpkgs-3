From: "hajdak" <hajdak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fish shell displays ? instead of Powerline symbols
Date: Mon, 21 Jan 2019 12:22:58 +0000
Message-ID: <54418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54418
X-GitHub-Login: hajdak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Fish themes that use Powerlines symbols (like Bob the fish) displays ? instead of proper Powerline symbols.

### Steps to reproduce

- Install Nix on Ubuntu using nix-user-chroot method.
- In terminal emulator with Powerline compatible font set (like for example one of NerdFonts) start Bash using nix-user-chroot and set Nix environment variables using Nix script.
- Install Fish shell using Nix.
- Start Fish
- Enable Fish theme that uses Powerline symbols like for example Bob the fish: https://github.com/oh-my-fish/theme-bobthefish
- Instead of Powerline symbols ? symbols are displayed.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.4.0-141-generic, Ubuntu, 16.04.5 LTS (Xenial Xerus)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.1`
 - channels(rafalh): `"nixpkgs-19.03pre166740.422b6bd489a"`
 - nixpkgs: `/home/rafalh/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54418
