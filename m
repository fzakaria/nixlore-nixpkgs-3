From: "memberbetty" <memberbetty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plasma5 device notifier with FAT32 usb stick
Date: Thu, 31 Jan 2019 14:26:56 +0000
Message-ID: <54992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54992
X-GitHub-Login: memberbetty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When I input a USB stick with FAT32 (as determined by gparted) file system Plasma5 does not recognize it via the Device Notifier. 

With other file systems,  Device Notifier offers to mount the filesystem, etc. 

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.95, NixOS, 18.09.git.7f3df85 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1571.7795a7ad5f0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54992
