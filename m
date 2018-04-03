From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs.tcltls doesn't seem to work / add tcl.withPackages
Date: Tue, 03 Apr 2018 20:23:46 +0000
Message-ID: <38406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38406
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I can't see how to get the `nixpkgs.tcltls` package to work. It doesn't seem to be available to Tcl.

### Steps to reproduce

```
> nix run nixpkgs.tcl nixpkgs.tcltls
bash-3.2$ tclsh
% package require tls
can't find package tls
```

## Technical details

 - system: `"x86_64-darwin"`
 - host os: `Darwin 16.7.0, macOS 10.12.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixpkgs-18.09pre133932.ee28e35ba37"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38406
