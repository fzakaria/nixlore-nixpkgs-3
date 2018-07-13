From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: programs.firejail.enable = true option is missing
Date: Fri, 13 Jul 2018 15:48:20 +0000
Message-ID: <43488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43488
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
It should be easy to use the package `firejail` on NixOS. Currently, that is not the case, because it requires to know about the details of e.g. `security.wrappers` (and its previous version before that).

An example configuration to use firejail with dangerous applications like vlc and mplayer would be most welcome in the documentation.

### Steps to reproduce
`man configuration.nix`
Press `/` 
Type `firejail`
Discover there are no results.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.48, NixOS, 18.03.git.411cc55 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43488
