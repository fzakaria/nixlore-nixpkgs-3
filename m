From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] ue4: remove
Date: Sun, 30 Dec 2018 23:11:27 +0000
Message-ID: <53092.patch.fb82968d4aa6@nixpkgs.nixlore.dev>
In-Reply-To: <53092@nixpkgs.nixlore.dev>
References: <53092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53092/commits/fb82968d4aa62484c454c66ee7976b093175965c
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/ue4/cdn-deps.nix              | 7028 ----------------------
 pkgs/games/ue4/default.nix               |   83 -
 pkgs/games/ue4/generate-expr-from-cdn.sh |   37 -
 pkgs/top-level/all-packages.nix          |    2 -
 4 files changed, 7150 deletions(-)
 delete mode 100644 pkgs/games/ue4/cdn-deps.nix
 delete mode 100644 pkgs/games/ue4/default.nix
 delete mode 100644 pkgs/games/ue4/generate-expr-from-cdn.sh

[nixlore: this patch is 479166 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/games/ue4/cdn-deps.nix b/pkgs/games/ue4/cdn-deps.nix
diff --git a/pkgs/games/ue4/default.nix b/pkgs/games/ue4/default.nix
diff --git a/pkgs/games/ue4/generate-expr-from-cdn.sh b/pkgs/games/ue4/generate-expr-from-cdn.sh
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/fb82968d4aa62484c454c66ee7976b093175965c.patch
