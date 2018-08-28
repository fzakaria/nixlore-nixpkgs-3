From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nodePackages: 6_x -> 8_x
Date: Tue, 28 Aug 2018 10:06:28 +0000
Message-ID: <45700.patch.bf56bc7b4948@nixpkgs.nixlore.dev>
In-Reply-To: <45700@nixpkgs.nixlore.dev>
References: <45700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45700/commits/bf56bc7b49486f489167ae64c8017d8c48c21a55
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/node.section.md      |    14 +-
 pkgs/development/node-packages/default-v6.nix |    81 +-
 pkgs/development/node-packages/default-v8.nix |    86 +-
 .../node-packages/node-packages-v10.nix       |    48 +-
 .../node-packages/node-packages-v6.json       |   119 +-
 .../node-packages/node-packages-v6.nix        | 51344 +-------------
 .../node-packages/node-packages-v8.json       |   117 +-
 .../node-packages/node-packages-v8.nix        | 56225 ++++++++++++++--
 pkgs/top-level/all-packages.nix               |     2 +-
 9 files changed, 51678 insertions(+), 56358 deletions(-)

[nixlore: this patch is 3898997 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/doc/languages-frameworks/node.section.md b/doc/languages-frameworks/node.section.md
diff --git a/pkgs/development/node-packages/default-v6.nix b/pkgs/development/node-packages/default-v6.nix
diff --git a/pkgs/development/node-packages/default-v8.nix b/pkgs/development/node-packages/default-v8.nix
diff --git a/pkgs/development/node-packages/node-packages-v10.nix b/pkgs/development/node-packages/node-packages-v10.nix
diff --git a/pkgs/development/node-packages/node-packages-v6.json b/pkgs/development/node-packages/node-packages-v6.json
diff --git a/pkgs/development/node-packages/node-packages-v6.nix b/pkgs/development/node-packages/node-packages-v6.nix
diff --git a/pkgs/development/node-packages/node-packages-v8.json b/pkgs/development/node-packages/node-packages-v8.json
diff --git a/pkgs/development/node-packages/node-packages-v8.nix b/pkgs/development/node-packages/node-packages-v8.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/bf56bc7b49486f489167ae64c8017d8c48c21a55.patch
