From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam play doesn't work
Date: Sun, 02 Sep 2018 04:47:54 +0000
Message-ID: <45927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45927
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Not entirely sure why, and I don't have much information about it.
My best guess is there's some missing dependency in the steam runtime nix puts together.

### Steps to reproduce
Install Steam
Attempt to play a steam play game.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.5, NixOS, 18.09pre150708.083220867c7 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos, nixpkgs"`
 - channels(okina): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45927
