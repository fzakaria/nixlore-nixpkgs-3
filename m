From: "mat8913" <mat8913@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bluetooth audio not working in GNOME
Date: Tue, 27 Nov 2018 08:03:50 +0000
Message-ID: <51099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51099
X-GitHub-Login: mat8913
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

My bluetooth headphones wont connect in GNOME. The solution described in the [Arch wiki](https://wiki.archlinux.org/index.php/Talk:Bluetooth_headset#GDMs_pulseaudio_instance_captures_bluetooth_headset) works for me, but it would be nice to have a fix included in NixOS.

### Steps to reproduce

Attempt to connect to bluetooth headphones and play audio through them in GNOME.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.4, NixOS, 18.09.1420.5d4a1a3897e (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1420.5d4a1a3897e"`
 - nixpkgs: `/home/matthew/.nix-defexpr`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51099
