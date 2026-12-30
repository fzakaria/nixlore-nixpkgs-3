From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] databricks-cli: 1.32.0 -> 1.34.0
Date: Wed, 30 Dec 2026 09:29:39 +0000
Message-ID: <609356.patch.c3dbccfdbeb0@nixpkgs.nixlore.dev>
In-Reply-To: <609356@nixpkgs.nixlore.dev>
References: <609356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609356/commits/c3dbccfdbeb00bd3aeaefac654e91cf28db1d26c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/databricks-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/da/databricks-cli/package.nix b/pkgs/by-name/da/databricks-cli/package.nix
index 39bc427af751..ca16b31322f6 100644
--- a/pkgs/by-name/da/databricks-cli/package.nix
+++ b/pkgs/by-name/da/databricks-cli/package.nix
@@ -9,7 +9,7 @@
 }:
 buildGoLatestModule (finalAttrs: {
   pname = "databricks-cli";
-  version = "1.32.0";
+  version = "1.34.0";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ buildGoLatestModule (finalAttrs: {
     owner = "databricks";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Gp8cFt+p/u71McPiDkV9Du9bl5NgeBjX5dJ7eifCabs=";
+    hash = "sha256-/1cMXF4NjgHEs305Iu/tnzq1UOeYvZHmxh3X15jr70s=";
   };
 
-  vendorHash = "sha256-Zc2Ms7mZkToTJI4NQMbTn+iJgMsi4RUCsB0w3DMV6J4=";
+  vendorHash = "sha256-Yf+DcBWhaNbm0Bn9oqeHJnlKNqkqj0DrgQHJ516S7Ro=";
 
   subPackages = [ "." ];
 
