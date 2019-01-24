From: "ar1a" <ar1a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.brittany fails to build
Date: Thu, 24 Jan 2019 11:36:53 +0000
Message-ID: <54534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54534
X-GitHub-Login: ar1a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

haskellPackages.brittany fails to build https://github.com/lspitzner/brittany
```
Setup: Encountered missing dependencies:
hspec >=2 && <2.6
```
### Steps to reproduce

nix-env -f "<nixpkgs>" -iA haskellPackages.brittany

## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.20.3, NixOS, 19.03pre167225.1b3affcbaa8 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.03pre167225.1b3affcbaa8"`
 - channels(aria): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54534
