From: "hajdak" <hajdak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Alacritty fails with: [ERROR] pw not found
Date: Fri, 12 Jul 2019 12:00:38 +0000
Message-ID: <64666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64666
X-GitHub-Login: hajdak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Alacritty when executed via nixGLNvidia fails with error: `[ERROR] pw not found`

### Steps to reproduce

- Install single user Nix on Ubuntu 16.04 using nix-user-chroot method.
- Install nixGL: https://github.com/guibou/nixGL
- Install alacritty
- Run `nixGLNvidia alacritty`

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.4.0-151-generic, Ubuntu, 16.04.6 LTS (Xenial Xerus)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.2`
 - channels(rafalh): `"nixpkgs-19.09pre185219.ed86bbad84c"`
 - nixpkgs: `/home/rafalh/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64666
