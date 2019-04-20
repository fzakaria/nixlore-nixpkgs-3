From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Guake won't start on NixOS 19.03
Date: Sat, 20 Apr 2019 19:17:32 +0000
Message-ID: <59930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59930
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I am trying to start the guake terminal under a gnome3 desktop and get 
```
[ERROR] Unable to start Guake, missing mandatory dependency: Keybinder 3
```
Looking at its derivation `keybinder3` is part of the `buildInputs` and should be there. Any ideas what's going wrong here? 

### Steps to reproduce
```
nix-env -i guake
guake
```

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.35, NixOS, 19.03.172286.8ea36d73256 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.172286.8ea36d73256"`
 - channels(markus): `"nixpkgs-19.03.172286.8ea36d73256"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59930
