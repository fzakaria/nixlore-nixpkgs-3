From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pantheon: suspend message has random icon
Date: Thu, 09 May 2019 09:18:33 +0000
Message-ID: <61184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61184
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

![Screenshot from 2019-05-09 11-10-59](https://user-images.githubusercontent.com/91113/57441962-44915680-724b-11e9-8ee4-e36eea0c8cfe.png)

I had an AppImage of [Pathephone](https://pathephone.github.io/) and added it to the menu. Then i removed the AppImage file but don't know how to remove the menu entry. In Pantheon, the icon of Pathephone is used in this suspend message, what makes no sense.

On my other notebook, the icon of Signal is used.

![Screenshot from 2019-05-09 21-39-00](https://user-images.githubusercontent.com/91113/57481730-0d4e9400-72a3-11e9-8622-24eeae59c877.png)

cc @worldofpeace 

### Steps to reproduce

0. wait for the message to show up

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.40, NixOS, 19.03.172496.3e7300cf049 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.172496.3e7300cf049, nixos-hardware, nixos-unstable-19.09pre178795.2ec5e9595be"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61184
