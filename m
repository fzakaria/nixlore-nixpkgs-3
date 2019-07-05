From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nodePackages: Regenerate node packages for nodejs 10 & 12
Date: Fri, 05 Jul 2019 11:25:20 +0000
Message-ID: <64336.patch.fae732edb118@nixpkgs.nixlore.dev>
In-Reply-To: <64336@nixpkgs.nixlore.dev>
References: <64336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64336/commits/fae732edb11876800db7b9f1eebbc7c553a9c99b
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/composition-v10.nix         |     2 +-
 .../node-packages/composition-v12.nix         |     4 +-
 .../development/node-packages/default-v10.nix |     9 -
 pkgs/development/node-packages/generate.sh    |     1 -
 pkgs/development/node-packages/node-env.nix   |   152 +-
 .../node-packages/node-packages-v10.json      |    48 +-
 .../node-packages/node-packages-v10.nix       | 25476 +++++++++-------
 .../node-packages/node-packages-v12.nix       |    36 +-
 pkgs/top-level/all-packages.nix               |     2 +-
 9 files changed, 14597 insertions(+), 11133 deletions(-)

[nixlore: this patch is 1090309 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/composition-v10.nix b/pkgs/development/node-packages/composition-v10.nix
diff --git a/pkgs/development/node-packages/composition-v12.nix b/pkgs/development/node-packages/composition-v12.nix
diff --git a/pkgs/development/node-packages/default-v10.nix b/pkgs/development/node-packages/default-v10.nix
diff --git a/pkgs/development/node-packages/generate.sh b/pkgs/development/node-packages/generate.sh
diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
diff --git a/pkgs/development/node-packages/node-packages-v10.json b/pkgs/development/node-packages/node-packages-v10.json
diff --git a/pkgs/development/node-packages/node-packages-v10.nix b/pkgs/development/node-packages/node-packages-v10.nix
diff --git a/pkgs/development/node-packages/node-packages-v12.nix b/pkgs/development/node-packages/node-packages-v12.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/fae732edb11876800db7b9f1eebbc7c553a9c99b.patch
