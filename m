From: "xurei" <xurei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot open gnome-control-center
Date: Mon, 22 Oct 2018 10:16:16 +0000
Message-ID: <48819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48819
X-GitHub-Login: xurei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
After a upgrade, I cannot open the control center anymore.


### Steps to reproduce
```
$ gnome-control-center
/run/current-system/sw/bin/gnome-control-center: error while loading shared libraries: /nix/store/4wpcqa1y23rpqk5mpjl5yz86c4nc5hvg-clutter-gtk-1.8.4/lib/libclutter-gtk-1.0.so.0: invalid ELF header
```


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.76, NixOS, 18.03.133311.5d19e3e78fb (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.03.133311.5d19e3e78fb, unstable-19.03pre155751.45a419ab5a2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

Please tell me if you need any more information about this issue (gnome version etc.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48819
