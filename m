From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Xmonad is broken
Date: Fri, 12 May 2017 08:47:03 +0000
Message-ID: <25730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25730
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

xmonad recompilation is broken

```
Error detected while loading xmonad configuration file: /home/nick/.xmonad/xmonad.hs
Failed to load interface for ‘Data.Default.Instances.Containers’
There are files missing in the ‘data-default-instances-containers-0.0.1’ package,
try running 'ghc-pkg check'.
Use -v to see a list of the files searched for.
```

### Steps to reproduce

Issue `xmonad --recompile`

## Technical details

* System: 17.09pre107265.0afb6d789c (Hummingbird)
* Nix version: nix-env (Nix) 1.11.9
* Nixpkgs version: "17.09pre107265.0afb6d789c"
* Sandboxing enabled: yes

This exact config compiles fine on my other nixos machine, at version 17.09pre106117.c90998d5cf

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25730
