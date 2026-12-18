From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] databricks-cli: 1.30.0 -> 1.32.0
Date: Fri, 18 Dec 2026 00:36:22 +0000
Message-ID: <604012.patch.fa72ae03544e@nixpkgs.nixlore.dev>
In-Reply-To: <604012@nixpkgs.nixlore.dev>
References: <604012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604012/commits/fa72ae03544e5c357b837c9c73fdcde82ece8f55
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/databricks-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/da/databricks-cli/package.nix b/pkgs/by-name/da/databricks-cli/package.nix
index be3a857111fb..39bc427af751 100644
--- a/pkgs/by-name/da/databricks-cli/package.nix
+++ b/pkgs/by-name/da/databricks-cli/package.nix
@@ -9,7 +9,7 @@
 }:
 buildGoLatestModule (finalAttrs: {
   pname = "databricks-cli";
-  version = "1.30.0";
+  version = "1.32.0";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ buildGoLatestModule (finalAttrs: {
     owner = "databricks";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RrAAaBkqj0eh6rqKl0ZpDtYzvKPDPrYllAF6DbGbAJg=";
+    hash = "sha256-Gp8cFt+p/u71McPiDkV9Du9bl5NgeBjX5dJ7eifCabs=";
   };
 
-  vendorHash = "sha256-lefjXwC63yKiVOkJ2vuIjo4s5694FRvKHZ6/NlT2Ics=";
+  vendorHash = "sha256-Zc2Ms7mZkToTJI4NQMbTn+iJgMsi4RUCsB0w3DMV6J4=";
 
   subPackages = [ "." ];
 
