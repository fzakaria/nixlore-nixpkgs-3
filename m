From: "ljdwigney" <ljdwigney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Segmentation fault when launching gnome-boxes
Date: Fri, 21 Dec 2018 08:04:08 +0000
Message-ID: <52611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52611
X-GitHub-Login: ljdwigney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When trying to launch gnome-boxes from the launcher nothing happens. However launching from the command line gives the error saying a seg fault has occurred.


### Steps to reproduce
Install gnome3.gnome-boxes 
Run it from the commandline or launcher


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.88, NixOS, 19.03pre162671.44b02b52ea6 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-19.03pre162671.44b02b52ea6"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52611
