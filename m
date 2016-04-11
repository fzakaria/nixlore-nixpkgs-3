From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VLC opens two separate windows.
Date: Mon, 11 Apr 2016 20:48:24 +0000
Message-ID: <14610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14610
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

VLC shows the video in a separate window. I get two windows, one with the controls and the menus, and the other with the video.
This persists after clearing/resetting/changing the defaults, especially the option "integrate video in the interface" (loosely translated from french).

This is a know issue with vlc that appeared on other distros. See for example https://wiki.videolan.org/Ubuntu/#Separate_video_window or https://forum.videolan.org/viewtopic.php?t=117131 (among others, internet has plenty of these). However, there is no clear fix for it.

Does anyone observe the same behavior.
### Steps to reproduce

Run any video with vlc.
## Technical details

gnome(ish) desktop with i3.
vlc from nixos.qt5.vlc (selected or updated by name)
- System: (NixOS) 16.09pre79453.32b7b00 (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09pre79453.32b7b00

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14610
