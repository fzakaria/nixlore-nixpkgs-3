From: "karolchmist" <karolchmist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Terminator doesn't work
Date: Wed, 06 Mar 2019 07:41:19 +0000
Message-ID: <56934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56934
X-GitHub-Login: karolchmist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Terminator doesn't work on latest `nixos-unstable`. It used to work until the last update of my NixOS.

### Steps to reproduce

While trying to run `terminator`, I get 
```
You need to install the python bindings for gobject, gtk and pango to run Terminator.
```

My terminator links to 
```
/nix/store/wqlm1fi4d50wzzqan3bq4hqskrckxzhy-terminator-1.91/bin/terminator
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.104, NixOS, 19.09.git.34aa254 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(karol): `""`
 - channels(root): `""`
 - nixpkgs: `/etc/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56934
