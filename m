From: "arximboldi" <arximboldi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: soulseekqt: does not take keyboard input
Date: Sat, 04 Aug 2018 13:31:05 +0000
Message-ID: <44454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44454
X-GitHub-Login: arximboldi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The program SoulseekQt does not take keyboard input.

### Steps to reproduce

Open `soulseekqt` from the `soulseekqt` package. Mouse input, clicking at things, works properly. However, typing anything in a box or even trying to navigate (scrolling etc) or any other of keyboard interaction does not work -- i.e. the program seems to not receive the input at all.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.59, NixOS, 18.03.133029.d0c868ec17c (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.03, nixos-unstable-18.09pre147850.2428f5dda13"`
 - channels(raskolnikov): `"nixos-18.03.133029.d0c868ec17c, nixos-unstable, nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44454
