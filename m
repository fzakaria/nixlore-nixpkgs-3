From: "lebel" <lebel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Path in android-udev-rules
Date: Wed, 15 Nov 2017 15:39:36 +0000
Message-ID: <31704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31704
X-GitHub-Login: lebel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Should the path of $out/**lib**/udev/rules.d/51-android.rules be $out/**etc**/udev/rules.d/51-android.rules ?
Currently, the file doesn't appear in my /etc/udev/rules.d and is nowhere to be found on the system to be used by udev, it seems.

### Steps to reproduce

Install the package in /etc/nixos/configuration.nix

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.61, NixOS, 17.09.2055.c19136c4c9 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-17.09.2055.c19136c4c9"`
 - channels(lebeld): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31704
