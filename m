From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: minimal.nix: deprecated option use for NixOS manual
Date: Mon, 28 Jan 2019 13:59:25 +0000
Message-ID: <54791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54791
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When building configurations/images with minimal.nix, the warning appears:

```
warning: The option `services.nixosManual.enable' defined in `/home/local/ck/code/fc/nixpkgs-channels/nixos/modules/profiles/minimal.nix' has been renamed to `documentation.nixos.enable'.
````

### Steps to reproduce

`nix-instantiate nixos/release-combined.nix`

Tested on bc41317e24317b0f506287f2d5bab00140b9b50e

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-43-generic, Ubuntu, 18.04.1 LTS (Bionic Beaver)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - nixpkgs: `/home/local/ck/code/fc/nixpkgs-channels`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54791
