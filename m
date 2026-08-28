From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] openspec: 2.4.1 -> 2.5.0
Date: Fri, 28 Aug 2026 20:54:32 +0000
Message-ID: <557507.patch.49c0da730cd8@nixpkgs.nixlore.dev>
In-Reply-To: <557507@nixpkgs.nixlore.dev>
References: <557507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557507/commits/49c0da730cd874b2720126a4bd4b06f90c130913
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openspec/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openspec/package.nix b/pkgs/by-name/op/openspec/package.nix
index 8310c99ab73b..21e32da77629 100644
--- a/pkgs/by-name/op/openspec/package.nix
+++ b/pkgs/by-name/op/openspec/package.nix
@@ -13,7 +13,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "openspec";
-  version = "2.4.1";
+  version = "2.5.0";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -21,14 +21,14 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "Fission-AI";
     repo = "OpenSpec";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-49CxxtsfSjxFrMl/9nCf4aXH/5I7PgTX8/2odLGDKmE=";
+    hash = "sha256-/QkQTu1xD8EeskOtyg+V/Hb4M00QPDIIKtcDwcQYLds=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_10;
     fetcherVersion = 3;
-    hash = "sha256-wJvekAALhgVkZlWOGVIQER3lgAEeOUE4wTilCpoDS5E=";
+    hash = "sha256-qI10VOLcSTuDVjYiDmamzqIBESxiwiS1apGgdgswwHs=";
   };
 
   nativeBuildInputs = [
