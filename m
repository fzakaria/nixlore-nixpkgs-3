From: "bug-buster-yom" <bug-buster-yom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Some packages do not use absolute gapplication path in desktop files
Date: Mon, 31 Dec 2018 09:04:30 +0000
Message-ID: <53111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53111
X-GitHub-Login: bug-buster-yom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Icons are missing in the menu for some applications. At least Gnome Maps and Gnome Weather.

Application are installed and can be invoked by command lines. It seems that it is just `.desktop` files that are missing.


### Steps to reproduce

Install Gnome Maps and/or Gnome Weather. Related icons won't show in the Gnome Menu.

This can be worked around by creating `.desktop` files in `~/local/share/applications` for the user.

## Technical details

- system: `"x86_64-linux"`
- host os: `Linux 4.14.88, NixOS, 18.09.1676.7e88992a8c7 (Jellyfish)`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.1.3`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53111
