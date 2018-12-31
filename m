From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.wl-pprint-extras missing dependence
Date: Mon, 31 Dec 2018 12:10:39 +0000
Message-ID: <53119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53119
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
Setup: Encountered missing dependencies:
containers >=0.4 && <0.6
```
### Steps to reproduce
```
nix-build -A haskellPackages.dates
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.20.0, NixOS, 19.03pre164715.201d739b0ff (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-19.03pre164715.201d739b0ff"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53119
