From: "kliu128" <kliu128@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Clementine fails to build with GCC 7
Date: Sat, 03 Mar 2018 16:25:54 +0000
Message-ID: <36254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36254
X-GitHub-Login: kliu128
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Clementine fails to build with latest nixpkgs, crashing with the following error:



### Steps to reproduce

1. Attempt to install clementine.

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-ck1, NixOS, 18.03.git.569af6c (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `""`
 - nixpkgs: `/etc/nixos/nixpkgs`
```

(Using modified version of nixpkgs 831ef4756e372bfff77332713ae319daa3a42742)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36254
