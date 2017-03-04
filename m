From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: x11-ssh-askpass window not sized correctly
Date: Sat, 04 Mar 2017 18:45:51 +0000
Message-ID: <23498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23498
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The window opened by x11-ssh-askpass is too small to display its contents.


### Steps to reproduce
Run x11-ssh-askpass.


## Technical details
My SSH-askpass is from nixpkgs 16.09.1803.40de598, running on NixOS with i3wm.
/nix/store/bpxr2305m7yiadjkh7g9xc3dzcqh5jmy-x11-ssh-askpass-1.2.4.1.drv
leading to
/nix/store/bs30q10v2gb9cwgdppqiv6h3lj0j3blw-x11-ssh-askpass-1.2.4.1/libexec/x11-ssh-askpass

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23498
