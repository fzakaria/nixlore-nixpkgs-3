From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: setxkbmap: broken zsh completion
Date: Tue, 04 Sep 2018 04:42:13 +0000
Message-ID: <46025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46025
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
setxkbmap -                                                                                                                                                                                                                                              
_setxkbmap_files:6: no matches found: /symbols/**/*~*README(.)
```
### Steps to reproduce
type "setxkbmap" then try to trigger completion with <tab>

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.24, NixOS, 18.09.git.baa158d (Jellyfish)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - nixpkgs: `/home/teto/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46025
