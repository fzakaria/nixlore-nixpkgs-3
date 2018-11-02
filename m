From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GHC is missing a manpage
Date: Fri, 02 Nov 2018 02:42:46 +0000
Message-ID: <49627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49627
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
$ man ghc 
No manual entry for ghc
```

Several issues addressed this point by enabling sphinx documentation https://github.com/NixOS/nixpkgs/pull/21434 and https://github.com/NixOS/nixpkgs/issues/20281.
However as of `ghc-8.4.3` and `nixos-18.09` a manpage is missing from both outputs (`.doc` and `.out`).

In addition,  a manpage can still be found in other [distros](https://manpages.debian.org/unstable/ghc/ghc.1.en.html) so it seems something is preventing its creation.

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.76, NixOS, 18.09.git.1bbd79f (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(unode): `"nixos-unstable-18.03pre117690.ab2cc75f78"`
 - nixpkgs: `/var/nixpkgs-channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49627
