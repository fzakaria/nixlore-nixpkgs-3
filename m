From: "castilma" <castilma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libreoffice constant high cpu usage.
Date: Fri, 23 Mar 2018 16:03:04 +0000
Message-ID: <37703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37703
X-GitHub-Login: castilma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
libreoffices cpu usage is constantly on 100% (one core).


### Steps to reproduce
$ libreoffice
javaldx: Could not find a Java Runtime Environment!
Warning: failed to read path from javaldx

look with a taskmanager at libreoffices cpu usage.

## Technical details
libreoffice-5.4.5.1

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.27, NixOS, 18.03pre131327.0e7c9b32817 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(mcd): `""`
 - channels(root): `"nixos-18.03pre131327.0e7c9b32817, nixos-1709-17.09.3194.edf1079d43f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37703
