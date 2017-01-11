From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Regenerate node packages
Date: Wed, 11 Jan 2017 16:16:12 +0000
Message-ID: <21809.patch.3c3d1afd2277@nixpkgs.nixlore.dev>
In-Reply-To: <21809@nixpkgs.nixlore.dev>
References: <21809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21809/commits/3c3d1afd22775a1ce814093e973024df90e21fb1
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/sbot/generated.nix             | 11796 ----------------
 .../node-packages/composition-v4.nix          |     4 +-
 .../node-packages/composition-v6.nix          |     4 +-
 pkgs/development/node-packages/node-env.nix   |   113 +-
 .../node-packages/node-packages-v4.nix        |  6120 ++++----
 .../node-packages/node-packages-v6.nix        |  5027 +++----
 .../node-packages/node-packages.json          |     1 +
 7 files changed, 5152 insertions(+), 17913 deletions(-)
 delete mode 100644 pkgs/applications/networking/sbot/generated.nix

[nixlore: this patch is 1210070 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/networking/sbot/generated.nix b/pkgs/applications/networking/sbot/generated.nix
diff --git a/pkgs/development/node-packages/composition-v4.nix b/pkgs/development/node-packages/composition-v4.nix
diff --git a/pkgs/development/node-packages/composition-v6.nix b/pkgs/development/node-packages/composition-v6.nix
diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
diff --git a/pkgs/development/node-packages/node-packages-v4.nix b/pkgs/development/node-packages/node-packages-v4.nix
diff --git a/pkgs/development/node-packages/node-packages-v6.nix b/pkgs/development/node-packages/node-packages-v6.nix
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/3c3d1afd22775a1ce814093e973024df90e21fb1.patch
