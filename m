From: "mrkkrp" <mrkkrp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: caffe: make it build-able on OS X
Date: Tue, 07 Aug 2018 04:33:33 +0000
Message-ID: <44588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44588
X-GitHub-Login: mrkkrp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Currently `caffe` derivation has:

```
platforms = platforms.linux;
```

https://github.com/nixos/nixpkgs/blob/master/pkgs/applications/science/math/caffe/default.nix#L91

But apparently it can be built on OS X:

http://caffe.berkeleyvision.org/install_osx.html

Would it be possible to adjust the code so OS X is supported?

### Steps to reproduce

Trying to build `caffe` on a Mac, I guess.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.54, NixOS, 18.09pre145679.dae9cf6106d (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1pre6148_a4aac7f`
 - channels(root): `"nixos-18.09pre145679.dae9cf6106d"`
warning: Nix search path entry '/home/mark/.nix-defexpr/channels' does not exist, ignoring
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44588
