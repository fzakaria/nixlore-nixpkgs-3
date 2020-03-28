From: "Sander van der Burg" <svanderburg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] nodePackages: regenerate with node2nix 1.8.0
Date: Sat, 28 Mar 2020 01:14:08 +0000
Message-ID: <83556.patch.ba3ef05e9267@nixpkgs.nixlore.dev>
In-Reply-To: <83556@nixpkgs.nixlore.dev>
References: <83556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83556/commits/ba3ef05e926733a3f388ccaf168ff69cc0bcdd37
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/composition-v10.nix         |    2 +-
 .../node-packages/composition-v12.nix         |    2 +-
 .../node-packages/composition-v13.nix         |    2 +-
 pkgs/development/node-packages/node-env.nix   |    8 +-
 .../node-packages/node-packages-v10.nix       | 7885 +++++++++--------
 .../node-packages/node-packages-v12.nix       |  189 +-
 .../node-packages/node-packages-v13.nix       |  140 +-
 7 files changed, 4321 insertions(+), 3907 deletions(-)

[nixlore: this patch is 682722 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/composition-v10.nix b/pkgs/development/node-packages/composition-v10.nix
diff --git a/pkgs/development/node-packages/composition-v12.nix b/pkgs/development/node-packages/composition-v12.nix
diff --git a/pkgs/development/node-packages/composition-v13.nix b/pkgs/development/node-packages/composition-v13.nix
diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
diff --git a/pkgs/development/node-packages/node-packages-v10.nix b/pkgs/development/node-packages/node-packages-v10.nix
diff --git a/pkgs/development/node-packages/node-packages-v12.nix b/pkgs/development/node-packages/node-packages-v12.nix
diff --git a/pkgs/development/node-packages/node-packages-v13.nix b/pkgs/development/node-packages/node-packages-v13.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/ba3ef05e926733a3f388ccaf168ff69cc0bcdd37.patch
