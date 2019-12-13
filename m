From: "Th0rgal" <Th0rgal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to download package nerdfonts
Date: Fri, 13 Dec 2019 16:14:12 +0000
Message-ID: <75606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75606
X-GitHub-Login: Th0rgal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When I do ``home-manager switch`` it is blocked. 
Image: https://zupimages.net/up/19/50/72tl.jpg

**To Reproduce**
Steps to reproduce the behavior:
1. Add ``nerdfonts`` to ``home.packages`` in ``home.nix``. Screenshot: https://zupimages.net/up/19/50/ls6k.jpg
2. Save and perform ``home-manager switch``

**Expected behavior**
It will try to download nerdfonts from github but it'll never end.

**Screenshots**
Image: https://zupimages.net/up/19/50/72tl.jpg

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.2, NixOS, 19.09.1549.45ea6092203 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(thomas): `""`
 - channels(root): `"home-manager, nixos-19.09.1549.45ea6092203"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  https://github.com/NixOS/nixpkgs/tree/master/pkgs/data/fonts/nerdfonts
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75606
