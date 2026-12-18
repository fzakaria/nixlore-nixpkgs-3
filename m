From: "VuiMuich" <vuimuich@quantentunnel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] feather-tk: add vuimuich to maintainers
Date: Fri, 18 Dec 2026 12:16:21 +0000
Message-ID: <604187.patch.8a73bd022005@nixpkgs.nixlore.dev>
In-Reply-To: <604187@nixpkgs.nixlore.dev>
References: <604187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604187/commits/8a73bd02200561223c65d3281e2cf64e55f77e5e
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/feather-tk/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fe/feather-tk/package.nix b/pkgs/by-name/fe/feather-tk/package.nix
index a7027b3a2c91..3634f8818361 100644
--- a/pkgs/by-name/fe/feather-tk/package.nix
+++ b/pkgs/by-name/fe/feather-tk/package.nix
@@ -93,7 +93,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Lightweight toolkit for building cross-platform applications";
     homepage = "https://github.com/grizzlypeak3d/feather-tk";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ liberodark ];
+    maintainers = with lib.maintainers; [
+      liberodark
+      vuimuich
+    ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     badPlatforms = [
       # Broken on darwin with latest SDK, see https://github.com/grizzlypeak3d/feather-tk/issues/1
