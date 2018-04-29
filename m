From: "Dr-Lambda" <Dr-Lambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Package_=E2=80=98spring-103.0=E2=80=99_broken?=
Date: Sun, 29 Apr 2018 22:18:58 +0000
Message-ID: <39689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39689
X-GitHub-Login: Dr-Lambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Spring package is broken.

This is the error:
```
building Nix...
building the system configuration...
[31;1merror:[0m Package ‘spring-103.0’ in /nix/store/xdfsm3pdjalxl4l8lr7dswidhh8yr0qp-nixos-18.03.132021.c0c5571ec1a/nixos/pkgs/games/spring/default.nix:49 is marked as broken, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.

(use '--show-trace' to show detailed location information)
```


### Steps to reproduce

Try to install spring or springLobby from nixpkgs.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.34, NixOS, 18.03.132021.c0c5571ec1a (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - channels(lambda): `"nixos-17.03.1775.56da88a298"`
 - channels(root): `"nixos-18.03.132021.c0c5571ec1a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39689
