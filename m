From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gnome3.updateScript: Add freeze functionality
Date: Fri, 24 Apr 2020 22:07:37 +0000
Message-ID: <85968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85968
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change
On stable releases, we will want to change the freeze parameter in `pkgs/desktops/gnome-3/update.nix` to true to limit the gnome update script to only bump patch versions.

###### Things done
- [x] Tested on `release-20.03` branch with `freeze = true`
- [x] Tested on master branch

cc @worldofpeace @hedning

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85968
base-commit: 05d1546060b24fbbd6beff642241980f89f56c9c
