From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-software crash
Date: Wed, 09 May 2018 21:18:52 +0000
Message-ID: <40253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40253
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

even if if would work, what is the benefit of having it (in default gnome desktop)? maybe just remove it.

cc @jtojnar 

### Steps to reproduce

1. use gnome desktop
2. `gnome-software --verbose`

https://pastebin.com/TQcbXQ30
```
...
21:14:43:0364 Gs  Failed to map ISO639 to language names: cannot find source file : '/usr/pkg/share/xml/iso-codes/iso_639.xml'
Trace/breakpoint trap
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.39, NixOS, 18.03.132275.2352d46904d (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.1`
 - channels(root): `"nixos-18.03.132275.2352d46904d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40253
