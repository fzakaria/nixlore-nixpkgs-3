From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] libxc: 7.1.2 -> 7.2.1
Date: Wed, 16 Dec 2026 19:43:53 +0000
Message-ID: <603378.patch.8d2e6834ad8a@nixpkgs.nixlore.dev>
In-Reply-To: <603378@nixpkgs.nixlore.dev>
References: <603378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603378/commits/8d2e6834ad8ae7524d2e57a1a9e530086cae5ca5
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216194353.t2nMesmXkvuRe2m6-kw3p90iT2BuEszqfUWt62lSFms@z>

---
 pkgs/by-name/li/libxc/package.nix   | 2 +-
 pkgs/by-name/li/libxc_7/package.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libxc/package.nix b/pkgs/by-name/li/libxc/package.nix
index 7aacb7af06be..4e7a7b4992fe 100644
--- a/pkgs/by-name/li/libxc/package.nix
+++ b/pkgs/by-name/li/libxc/package.nix
@@ -13,7 +13,7 @@
 let
   versionHashes = {
     "6.2.2" = "sha256-JYhuyW95I7Q0edLIe7H//+ej5vh6MdAGxXjmNxDMuhQ=";
-    "7.1.2" = "sha256-aziifUOOrL8lkHiZQ8pb3RaKXvXs0mm4qB5gXHlkmZo=";
+    "7.2.1" = "sha256-c15GGKKMUwaE3qGCjusu5TiddKW8PgCb0rwmQcmClyM=";
   };
 
 in
diff --git a/pkgs/by-name/li/libxc_7/package.nix b/pkgs/by-name/li/libxc_7/package.nix
index 07f695208852..68e14f1118ef 100644
--- a/pkgs/by-name/li/libxc_7/package.nix
+++ b/pkgs/by-name/li/libxc_7/package.nix
@@ -2,4 +2,4 @@
   libxc,
 }:
 
-libxc.override { version = "7.1.2"; }
+libxc.override { version = "7.2.1"; }
