From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Changing in nVidia's download sources
Date: Sat, 29 Apr 2017 14:09:03 +0000
Message-ID: <25326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25326
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Nvidia discontinued their FTP access. [Announcement here](https://devtalk.nvidia.com/default/topic/1005867/unix-graphics-announcements-and-news/discontinuing-ftp-access-to-download-nvidia-com/)

Affected files(at least): 

 * https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/nvidia-x11/persistenced.nix
 * https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/nvidia-x11/settings.nix

### Steps to reproduce

Try to install unstable nvidia driver.

## Technical details

* System: 17.03.1033.99dfb6dce3 (Gorilla)
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: 17.09pre106045.7369fd0b51

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25326
