From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gvim: E25: GUI cannot be used: Not enabled at compile time
Date: Thu, 06 Sep 2018 22:44:57 +0000
Message-ID: <46224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46224
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

when I run gvim I get `E25: GUI cannot be used: Not enabled at compile time`
it worked before I upgraded my system to 18.09pre147850.2428f5dda13 (Jellyfish)

Maybe related, when I run an opengl app that used to work it says:
Error: GLX: Failed to load GLX



### Steps to reproduce

run gvim

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.59, NixOS, 18.09pre147850.2428f5dda13 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(andy): `""`
 - channels(root): `"nixos-18.09pre147850.2428f5dda13"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46224
