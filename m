From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ripwire: 0.7.1 -> 0.7.2
Date: Thu, 17 Dec 2026 08:50:28 +0000
Message-ID: <603591.patch.be1fd18ff25f@nixpkgs.nixlore.dev>
In-Reply-To: <603591@nixpkgs.nixlore.dev>
References: <603591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603591/commits/be1fd18ff25faf4df9fbf02990fd1b5c1f5586e5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/ripwire/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ri/ripwire/package.nix b/pkgs/by-name/ri/ripwire/package.nix
index 70648e87169c..4fa1e614e376 100644
--- a/pkgs/by-name/ri/ripwire/package.nix
+++ b/pkgs/by-name/ri/ripwire/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ripwire";
-  version = "0.7.1";
+  version = "0.7.2";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "redhat-et";
     repo = "ripwire";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8I/+NSM3+l1ANTxVckGrEzJPbEoDBUgvJDIq0MYWH2U=";
+    hash = "sha256-o/DDTNFWs4SIphObDBPC/Bx6nRb6wDazTTFaG9UGghk=";
   };
 
   # Unvendor tree-sitter
