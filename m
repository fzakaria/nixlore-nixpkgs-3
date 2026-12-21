From: "Brayd" <info@braydmedia.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Update pkgs/by-name/en/ente-desktop/package.nix
Date: Mon, 21 Dec 2026 21:22:08 +0000
Message-ID: <605720.patch.fa03d2f4c467@nixpkgs.nixlore.dev>
In-Reply-To: <605720@nixpkgs.nixlore.dev>
References: <605720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605720/commits/fa03d2f4c4678dd3e394946eb8100f669beabb1b
X-GitHub-Login: br4yd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: wrenchd <hello@wrenchd.dev>
---
 pkgs/by-name/en/ente-desktop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/en/ente-desktop/package.nix b/pkgs/by-name/en/ente-desktop/package.nix
index ee3627ca1730..7bc91edba937 100644
--- a/pkgs/by-name/en/ente-desktop/package.nix
+++ b/pkgs/by-name/en/ente-desktop/package.nix
@@ -246,7 +246,7 @@ buildNpmPackage (finalAttrs: {
   meta = {
     description = "Desktop (Electron) client for Ente Photos";
     homepage = "https://ente.io/";
-    changelog = "https://github.com/ente-io/photos-desktop/releases";
+    changelog = "https://github.com/ente/photos-desktop/releases";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [
       pinpox
