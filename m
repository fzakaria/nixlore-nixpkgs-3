From: "letres" <letres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KiCad 5 Simulator Fails to run
Date: Wed, 26 Jun 2019 04:16:18 +0000
Message-ID: <63798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63798
X-GitHub-Login: letres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The simulator is unable to run and when attempted it has a segmentation fault.
(ngspice is installed)

### Steps to reproduce
Start kicad from terminal
Open Eeschema under tools select simulate.
It opens a kicad error window that says 
"libngspice.so.0.0.0: cannot open shared 
object file: No such file or directory"
Click okay then open Eeschema which has a Warning window open that says
"Missing ngspice shared library"
After clicking Ok it closes and the terminal only has Segmentation Fault showing after the call.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.1.6, NixOS, 19.03.172801.1a27474d474 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.172801.1a27474d474"`
 - channels(emmer): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63798
