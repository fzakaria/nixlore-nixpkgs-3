From: "ar1a" <ar1a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: discord-haskell marked as broken, dependencies too strict?
Date: Fri, 05 Apr 2019 00:01:07 +0000
Message-ID: <58987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58987
X-GitHub-Login: ar1a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

discord-haskell is marked as broken. The most recent log I found was https://hydra.nixos.org/build/81859619/nixlog/1 and you can see the dependencies are too strict. I tried to install this package a few months ago before it was marked as broken and had the same issue.

### Steps to reproduce

create haskell project with `cabal init`. add discord-haskell to the dependencies, and set up a default.nix and whatnot. Observe.

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.0.3, NixOS, 19.09pre173349.07b42ccf2de (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.09pre173349.07b42ccf2de, nixos-stable-18.09.2243.63a09881b67"`
 - channels(aria): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58987
