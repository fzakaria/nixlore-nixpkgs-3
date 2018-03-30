From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: keepassx-community: Cannot mix incompatible Qt library
Date: Fri, 30 Mar 2018 19:17:11 +0000
Message-ID: <38148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38148
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When starting `keepassxc` from the package `keepassx-community`, it aborts and throws an error message.


### Steps to reproduce

```
# nix-env -iA nixos.keepassx-community
# keepassxc
Cannot mix incompatible Qt library (version 0x50900) with this library (version 0x50901)
Aborted
```


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.1.39, NixOS, 18.03.git.ee74e26 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-18.03pre121670.4cbbecc85db"`
 - channels(turion): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38148
