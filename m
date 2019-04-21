From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pantheon uses icons and settings from previous GNOME session
Date: Sun, 21 Apr 2019 20:09:46 +0000
Message-ID: <59982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59982
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I upgraded to 19.03 and switched from GNOME 3 to Pantheon.

I noticed that the elementary icons are not used.

![Screenshot from 2019-04-21 22-01-17](https://user-images.githubusercontent.com/91113/56474915-06d9b300-6481-11e9-83c0-1bccdb0be9c8.png)

the menu icons are also strange:
![Screenshot from 2019-04-21 21-41-44](https://user-images.githubusercontent.com/91113/56474929-3e485f80-6481-11e9-9820-aa20be78628e.png)

and the window decoration is huge for some apps:
![Screenshot from 2019-04-21 22-07-04](https://user-images.githubusercontent.com/91113/56474967-dba39380-6481-11e9-9849-e834bff41bb1.png)

With gnome-tweaks you see, that the default gnome theme and icons are used. I can set them to Elementary.

![Screenshot from 2019-04-21 22-15-00](https://user-images.githubusercontent.com/91113/56475053-56b97980-6483-11e9-9418-f34c70153b25.png)

![Screenshot from 2019-04-21 22-15-45](https://user-images.githubusercontent.com/91113/56475056-5a4d0080-6483-11e9-86e7-291bcf324a45.png)

@worldofpeace can you provide a one-liner to reset the settings and add it to the NixOS manual?

### Steps to reproduce

1. use gnome
2. then use pantheon

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.36, NixOS, 19.03.172311.454eea84a75 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(davidak): `""`
 - channels(root): `"nixos-19.03.172311.454eea84a75, nixos-hardware, nixos-unstable-19.09pre175916.1fc591f9a5b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59982
