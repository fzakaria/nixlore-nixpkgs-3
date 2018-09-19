From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plan9 bin paths seem incorrectly configured
Date: Wed, 19 Sep 2018 12:56:23 +0000
Message-ID: <46889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46889
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After installing plan9port, the only file under `/nix/store/7wq4afwhl5fd8ghfigv8qxsbd5widhpv-plan9port-2016-04-18/bin` is `9`; all the other binaries are not loaded onto the PATH and are found under `/nix/store/7wq4afwhl5fd8ghfigv8qxsbd5widhpv-plan9port-2016-04-18/plan9/bin/`

### Steps to reproduce

`nix-env -i plan9port`


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-34-generic, Ubuntu, 18.04.1 LTS (Bionic Beaver)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.1`
 - channels(brandon): `"nixos-19.03pre151837.ca2ba44cab4, nixpkgs-19.03pre151875.7c1b85cf6de"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/brandon/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46889
