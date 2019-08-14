From: "pirboazo" <pirboazo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LibreOffice Base : Postgresql SDBC missing
Date: Wed, 14 Aug 2019 09:14:45 +0000
Message-ID: <66611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66611
X-GitHub-Login: pirboazo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The SDBC pluging for postgresql Database is missing


### Steps to reproduce
The package is compil without the postgresql-sdbc.


## Technical details
LibreOffice Base 6.1
nix edit nixpkgs.libreoffice 
line 242 
    "--disable-postgresql-sdbc"

Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

- system: `"x86_64-linux"`
 - host os: `Linux 4.19.64, NixOS, 19.03.173251.56d94c8c69f (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.173251.56d94c8c69f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66611
