From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cadence doesn't see jack
Date: Mon, 11 Feb 2019 18:46:43 +0000
Message-ID: <55574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55574
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
cc maintainer: @bignaux

Some of the tools included with cadence need jack.
For example catia.
When I run it, I get a dialog saying: ``JACK is not available in this system, cannot use this application.``


### Steps to reproduce
```
nix-env -iA nixos.cadence 
catia
```


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.15-rt12, NixOS, 19.03pre168781.929cc78363e (Koi)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(bart): `""`
 - channels(root): `"nixos-19.03pre168781.929cc78363e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55574
