From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openspec: 2.3.0 -> 2.4.1
Date: Fri, 18 Dec 2026 20:10:27 +0000
Message-ID: <604379.patch.842fc059e6bb@nixpkgs.nixlore.dev>
In-Reply-To: <604379@nixpkgs.nixlore.dev>
References: <604379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604379/commits/842fc059e6bbd0e1904b440bd2cbac8ace6a7bb3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openspec/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openspec/package.nix b/pkgs/by-name/op/openspec/package.nix
index 657b83895ce1..8310c99ab73b 100644
--- a/pkgs/by-name/op/openspec/package.nix
+++ b/pkgs/by-name/op/openspec/package.nix
@@ -13,7 +13,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "openspec";
-  version = "2.3.0";
+  version = "2.4.1";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -21,14 +21,14 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "Fission-AI";
     repo = "OpenSpec";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kOFu70px3KKeu3ObiZiV9HoRWLTkjHH4bsWTyWGjkDE=";
+    hash = "sha256-49CxxtsfSjxFrMl/9nCf4aXH/5I7PgTX8/2odLGDKmE=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_10;
     fetcherVersion = 3;
-    hash = "sha256-ZDqOWsk6S+H4jsLBSnjG7mMVJ4IxAmzaebIWJQ7+mZI=";
+    hash = "sha256-wJvekAALhgVkZlWOGVIQER3lgAEeOUE4wTilCpoDS5E=";
   };
 
   nativeBuildInputs = [
