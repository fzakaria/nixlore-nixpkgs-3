From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snowflake: 2.15.4 -> 2.15.5
Date: Fri, 18 Dec 2026 02:02:43 +0000
Message-ID: <604030.patch.c17b83d7f11a@nixpkgs.nixlore.dev>
In-Reply-To: <604030@nixpkgs.nixlore.dev>
References: <604030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604030/commits/c17b83d7f11a1c1279a08c7b96f5bd9910595eee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snowflake/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sn/snowflake/package.nix b/pkgs/by-name/sn/snowflake/package.nix
index 6970e7493d4e..c9a2619f53a4 100644
--- a/pkgs/by-name/sn/snowflake/package.nix
+++ b/pkgs/by-name/sn/snowflake/package.nix
@@ -6,7 +6,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "snowflake";
-  version = "2.15.4";
+  version = "2.15.5";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ buildGoModule (finalAttrs: {
     owner = "anti-censorship/pluggable-transports";
     repo = "snowflake";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-5Q3zqNCpjaT4m+WKDhvNnhkEQEHHDsveA+RuIh6tvrI=";
+    hash = "sha256-zcP6tb5SOHOAwj2dtllCLp6RcvnGhsksgarbe77H6J8=";
   };
 
-  vendorHash = "sha256-vjkXoYV1MsdggTySNy7qHIu467sZmFH9aA48fBCqg60=";
+  vendorHash = "sha256-IViHPbzRoJzyO/bzMZgdRLu909yIeDcA+s4vZnHLStE=";
 
   meta = {
     description = "System to defeat internet censorship";
