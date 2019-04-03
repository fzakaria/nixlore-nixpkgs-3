From: "fogmorn" <fogmorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't install wpsoffice
Date: Wed, 03 Apr 2019 07:29:07 +0000
Message-ID: <58907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58907
X-GitHub-Login: fogmorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Can't install wpsoffice.
Got `error: cannot download wpsoffice-10.1.0.5672.tar.xz from any mirror`.



### Steps to reproduce
Download `nixos-19.03pre-x8664-linux.ova` and run this virtual machine.
Add `{ allowUnfree = true; }` to `~/.config/nixpkgs/config.nix`
Run as non-root user:
`nix-env -i wpsoffice-10.1.0.5672`


## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.32, NixOS, 19.09pre174310.69555825f84 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.09pre174310.69555825f84"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58907
