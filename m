From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdg-desktop-portal-generic: 3.0.0 -> 4.1.0
Date: Tue, 22 Dec 2026 06:56:39 +0000
Message-ID: <605876.patch.29095a93b69c@nixpkgs.nixlore.dev>
In-Reply-To: <605876@nixpkgs.nixlore.dev>
References: <605876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605876/commits/29095a93b69c6fcb9a9d4c0a0a48877f352d7241
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222065639.W-BhrJmy6DRa8H_KLG_xh3UEZ4rZ5rERhL_pR-_Umjc@z>

---
 pkgs/by-name/xd/xdg-desktop-portal-generic/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xd/xdg-desktop-portal-generic/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-generic/package.nix
index 559e45768a53..1cb349613d1b 100644
--- a/pkgs/by-name/xd/xdg-desktop-portal-generic/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal-generic/package.nix
@@ -11,13 +11,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "xdg-desktop-portal-generic";
-  version = "3.0.0";
+  version = "4.1.0";
 
   src = fetchFromGitHub {
     owner = "lamco-admin";
     repo = "xdg-desktop-portal-generic";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-tCIO1sT3m8zLWPtj12wJPC7aj5bqOcOUhdG928mXEBs=";
+    hash = "sha256-o0UGn39MfjmaTF82/0seGvUHRmk7XvI17gb8byi9dVI=";
   };
 
   __structuredAttrs = true;
@@ -30,7 +30,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail '/usr/libexec/' '${placeholder "out"}/libexec/'
   '';
 
-  cargoHash = "sha256-+FTRoMmZDDuBoq5h8hnUSUx36UmlIcH1C1fggS/RhlI=";
+  cargoHash = "sha256-b93cQ8SsEvWHB9TwCyxnHpUdSYiToJQbfubyA81WFic=";
 
   nativeBuildInputs = [
     pkg-config
