From: "Bastien Riviere" <babathriviere@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iosevka: 2.3.0 -> 2.3.2
Date: Sat, 26 Oct 2019 20:30:49 +0000
Message-ID: <72049.patch.a9e88bb2e9c1@nixpkgs.nixlore.dev>
In-Reply-To: <72049@nixpkgs.nixlore.dev>
References: <72049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72049/commits/a9e88bb2e9c145f5508721229f561fde946ea4d0
X-GitHub-Login: babariviere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit include:
- update iosevka version
- fix extraParameters, was not able to inject all needed settings
- format file
- update package.json
---
 pkgs/data/fonts/iosevka/default.nix           |   44 +-
 pkgs/data/fonts/iosevka/package.json          |    2 +-
 .../node-packages/node-packages-v10.nix       | 8473 ++++++++---------
 .../node-packages/node-packages-v12.nix       |   80 +-
 4 files changed, 4121 insertions(+), 4478 deletions(-)

[nixlore: this patch is 708813 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/data/fonts/iosevka/default.nix b/pkgs/data/fonts/iosevka/default.nix
diff --git a/pkgs/data/fonts/iosevka/package.json b/pkgs/data/fonts/iosevka/package.json
diff --git a/pkgs/development/node-packages/node-packages-v10.nix b/pkgs/development/node-packages/node-packages-v10.nix
diff --git a/pkgs/development/node-packages/node-packages-v12.nix b/pkgs/development/node-packages/node-packages-v12.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/a9e88bb2e9c145f5508721229f561fde946ea4d0.patch
