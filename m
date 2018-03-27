From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: translate-shell: can't open source file `/home/teto/.nix-profile/bin/metainfo.awk' for reading
Date: Tue, 27 Mar 2018 03:25:07 +0000
Message-ID: <37902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37902
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I have translate-shell installed via home-manager but I can't use it anymore due to

`gawk: fatal: can't open source file `/home/teto/.nix-profile/bin/metainfo.awk' for reading (No such file or directory)`
@ebzzry any idea ?

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.7, NixOS, 18.03.git.33de64e (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - channels(teto): `"nixos-17.09.3159.c665fcca9e7, nixos-unstable-18.03pre130932.cc4677c36ee"`
 - channels(root): `"nixos-18.03pre130932.cc4677c36ee, nixos-unstable"`
 - nixpkgs: `/home/teto/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37902
