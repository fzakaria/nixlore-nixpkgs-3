From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsite: 0.7.0-unstable-2026-12-09 -> 0.8.0-unstable-2026-12-18
Date: Sun, 20 Dec 2026 14:04:22 +0000
Message-ID: <605074.patch.cc842403f08f@nixpkgs.nixlore.dev>
In-Reply-To: <605074@nixpkgs.nixlore.dev>
References: <605074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605074/commits/cc842403f08ff4e267bbd6effd7163e3bbe25a36
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pk/pkgsite/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pk/pkgsite/package.nix b/pkgs/by-name/pk/pkgsite/package.nix
index a2c4eeec95c6..92850499b90d 100644
--- a/pkgs/by-name/pk/pkgsite/package.nix
+++ b/pkgs/by-name/pk/pkgsite/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule {
   pname = "pkgsite";
-  version = "0.7.0-unstable-2026-12-09";
+  version = "0.8.0-unstable-2026-12-18";
 
   src = fetchFromGitHub {
     owner = "golang";
     repo = "pkgsite";
-    rev = "17388929f9be566ff7de27f4781bf9b95472f4a5";
-    hash = "sha256-5cRCDXVNG7meQ645GvFpGw1cKNNpeea7d6SFpdakTuI=";
+    rev = "44572397acc7d2e886c5ee92a653d97a7a825f01";
+    hash = "sha256-J+HZRfvSqiEjhCgOOFSZ0t12fn6rVhMk9QmuTST/xS4=";
   };
 
-  vendorHash = "sha256-5zVjM8FENCWNa+zxjIPzY6uV8+j5L3jsqoFtfouRVkA=";
+  vendorHash = "sha256-xnqqqNrAYgbjS2M2z1EITNOdaBdP2kMfBsqhR+dhk/8=";
 
   subPackages = [ "cmd/pkgsite" ];
 
