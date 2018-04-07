From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox: PNG favicons show up as white square
Date: Sat, 07 Apr 2018 15:22:45 +0000
Message-ID: <38551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38551
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

![screenshot_2018-04-07_15-18-06](https://user-images.githubusercontent.com/1643293/38456720-5e0216e8-3a77-11e8-84be-47cd7781571e.png)

### Steps to reproduce

See: https://glowingbear.org/, or try installing Mailpile. This seems to only happen on sites that serve PNG favicons.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.29, NixOS, 18.09pre133640.ea145b68a01 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-overlay, nixos, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38551
