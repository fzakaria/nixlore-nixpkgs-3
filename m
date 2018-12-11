From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't build pkgsStatic.mariadb.connector-c
Date: Tue, 11 Dec 2018 21:41:04 +0000
Message-ID: <51885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51885
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I am unable to build `pkgsStatic.mariadb.connector-c` on Nixpkgs `ac19d5e34f384c66b71aecb921433acc5447bc51`.

### Steps to reproduce
```bash
$ nix-build '<nixpkgs>' -A pkgsStatic.mariadb.connector-c
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.4, NixOS, 18.09.1420.5d4a1a3897e (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1420.5d4a1a3897e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51885
