From: "babariviere" <babathriviere@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] iosevka: 1.4.3 -> 2.3.0
Date: Sat, 14 Sep 2019 20:20:05 +0000
Message-ID: <68820.patch.41b98797aeed@nixpkgs.nixlore.dev>
In-Reply-To: <68820@nixpkgs.nixlore.dev>
References: <68820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68820/commits/41b98797aeeda7758d91aabef9dece437f227c16
X-GitHub-Login: babariviere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use node2nix instead of reading package lock.
---
 pkgs/data/fonts/iosevka/default.nix           |   21 +-
 pkgs/data/fonts/iosevka/generate.sh           |    6 +
 .../fonts/iosevka/node-packages-generated.nix | 4257 +++++++++++++++++
 pkgs/data/fonts/iosevka/node-packages.json    |   20 +
 pkgs/data/fonts/iosevka/node-packages.nix     |   17 +
 pkgs/data/fonts/iosevka/package-lock.json     | 3037 ------------
 pkgs/data/fonts/iosevka/package-lock.nix      |  143 -
 7 files changed, 4309 insertions(+), 3192 deletions(-)
 create mode 100644 pkgs/data/fonts/iosevka/generate.sh
 create mode 100644 pkgs/data/fonts/iosevka/node-packages-generated.nix
 create mode 100644 pkgs/data/fonts/iosevka/node-packages.json
 create mode 100644 pkgs/data/fonts/iosevka/node-packages.nix
 delete mode 100644 pkgs/data/fonts/iosevka/package-lock.json
 delete mode 100644 pkgs/data/fonts/iosevka/package-lock.nix

[nixlore: this patch is 275122 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/data/fonts/iosevka/default.nix b/pkgs/data/fonts/iosevka/default.nix
diff --git a/pkgs/data/fonts/iosevka/generate.sh b/pkgs/data/fonts/iosevka/generate.sh
diff --git a/pkgs/data/fonts/iosevka/node-packages-generated.nix b/pkgs/data/fonts/iosevka/node-packages-generated.nix
diff --git a/pkgs/data/fonts/iosevka/node-packages.json b/pkgs/data/fonts/iosevka/node-packages.json
diff --git a/pkgs/data/fonts/iosevka/node-packages.nix b/pkgs/data/fonts/iosevka/node-packages.nix
diff --git a/pkgs/data/fonts/iosevka/package-lock.json b/pkgs/data/fonts/iosevka/package-lock.json
diff --git a/pkgs/data/fonts/iosevka/package-lock.nix b/pkgs/data/fonts/iosevka/package-lock.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/41b98797aeeda7758d91aabef9dece437f227c16.patch
