From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't be built Haskell gi-debusmenu (needed by taffybar-2.0.0)
Date: Tue, 08 May 2018 08:12:52 +0000
Message-ID: <40164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40164
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Failure while building haskell `gi-debusmenu`

### Steps to reproduce
https://hydra.nixos.org/build/73716251

## Technical details
```
λ ~ → nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.38, NixOS, 18.03.132217.c56ebaba1b0 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.1`
 - channels(root): `"nixos-18.03.132217.c56ebaba1b0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```
I am using:
```
λ ~ → cat .config/nixpkgs/.nixpkgs.json 
{
  "url": "https://github.com/NixOS/nixpkgs.git",
  "rev": "5d66a6bbdb78e8c25876146e185898b1afb71993",
  "date": "2018-05-08T08:23:07+01:00",
  "sha256": "1x3i5k087rc3c6c4g1l4wvagl1kcralygbdn1nz7zi5hic4adw04",
  "fetchSubmodules": true
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40164
