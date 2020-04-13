From: "Soundtoxin" <Soundtoxin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: some programs ignoring my gtk theme
Date: Mon, 13 Apr 2020 10:02:02 +0000
Message-ID: <85135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85135
X-GitHub-Login: Soundtoxin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
transmission-remote-gtk and pcmanfm are showing up white despite my gtk theme being dark and working fine elsewhere (lxappearance and deluge both show up dark)

**To Reproduce**
Steps to reproduce the behavior:
1. install (for example) pcmanfm and lxappearance
2. install and select adwaita-dark theme (I think part of gnome-themes-standard)
3. compare the look of pcmanfm and lxappearance

**Expected behavior**
I would think these should all be dark, or at least the same if not correct.

**Screenshots**
Clockwise from top left, transmission-remote-gtk, deluge, lxappearance
![2020-04-13-045407_grim](https://user-images.githubusercontent.com/3146494/79112017-3f823480-7d43-11ea-9ab8-089311444dc2.png)

pcmanfm
![2020-04-13-045541_grim](https://user-images.githubusercontent.com/3146494/79112020-414bf800-7d43-11ea-9005-c2c13fc608e1.png)


**Additional context**
I've only just realized this issue, so I'm unsure if it was something that broke or if it hasn't worked since I've used these programs.
edit: changing the theme in lxappearance to something else will live-update lxappearance and deluge, but transmission-remote-gtk and pcmanfm continue to not change.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.114, NixOS, 20.09pre220429.9b0d2f3fd15 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-20.09pre220429.9b0d2f3fd15"`
 - channels(brad): `"home-manager, nixos-20.09pre220429.9b0d2f3fd15"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: pcmanfm, transmission-remote-gtk
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85135
