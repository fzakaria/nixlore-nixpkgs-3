From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plasma5 lock of no return
Date: Tue, 13 Nov 2018 18:57:02 +0000
Message-ID: <50322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50322
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I was using a dual screen setup, then removed the USB-C cable feeding audio/video, etc. I closed the lid to go in suspend and then opened the lid again to find... that my mouse cursor of the touch pad was not being displayed in what's supposed to show the lock screen. I suspect that it was still showing the lock screen somewhere, but just not in a visible area. 

This rendered me unable to login to this laptop, until I killed my desktop session. Not cool. 

This never happened with 18.03, but it might just have been a coincidence. 

### Steps to reproduce
Unknown

## Technical details
- system: `"x86_64-linux"`
 - host os: `Linux 4.14.76, NixOS, 18.09.git.a4c4cbb (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50322
