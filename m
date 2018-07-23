From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] Upstream sessions
Date: Mon, 23 Jul 2018 03:13:41 +0000
Message-ID: <43992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43992
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
See https://github.com/NixOS/nixpkgs/issues/39871

This is just a first swallow, in the future pull requests we will want to convert more DEs and investigate Wayland.

###### Things done
- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
- [x] Tested via one or more NixOS tests
     - [x] `gnome3`
     - [x] `gnome3-gdm`
- [x] Tried to run upstream xsession (GNOME) in VM
     - [x] with GDM
     - [x] with lightdm
     - [x] with SDDM
- [x] Tried to run legacy xsession (Xfce) in VM
     - [x] with lightdm
     - [x] with gdm
- [x] Tried to run legacy combined xsession (xmonad+xterm) in VM
     - [x] with lightdm
     - [x] with gdm
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @hedning, @worldofpeace

---
GitHub: https://github.com/NixOS/nixpkgs/pull/43992
base-commit: 64e550c31f9119cb3e9335c83a5663d8c6bb71e0
