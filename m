From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE display resolution only 640x480 with DVI-to-VGA adapter
Date: Mon, 22 Apr 2019 20:32:20 +0000
Message-ID: <60054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60054
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

![IMG_20190422_221957](https://user-images.githubusercontent.com/91113/56578789-c425f100-65ce-11e9-82aa-9c9fc75f9cbf.jpg)

I have bootet the graphical 19.03 live-image on a gaming PC with NVIDIA GeForce GTX 960, connected an old LCD display with only VGA input using a DVI-to-VGA adapter.

The display resolution is 640x480 and can't be changed.

When i change to an active HDMI-to-VGA adapter, i get no signal. I have to reboot. With that i can go up to 1024x768.

The low resolution is probably a KDE plasma issue. I don't have the problem with Windows 10.

**Update**: glmark2 shows "VMWare,Inc" as GL_VENDOR.

### Steps to reproduce



## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.36, NixOS, 19.03.172312.330b9fac600 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.172312.330b9fac600"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60054
