From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome3 settings doesn't open anymore
Date: Fri, 14 Jun 2019 12:56:20 +0000
Message-ID: <63123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63123
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It crashes with:
```
Jun 14 14:54:01 t490s .gnome-control-[32688]: Settings schema 'org.gnome.mutter.wayland.keybindings' is not installed

```


### Steps to reproduce

Open the Keyboard settings option through the search bar.  Gnome control center won't start up.
Any subsequent starts will also crash.



## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.39, NixOS, 19.03pre-git (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.172880.49dc8087a20"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63123
