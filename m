From: "VuiMuich" <vuimuich@quantentunnel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] feather-tk: add vuimuich to maintainers
Date: Mon, 28 Dec 2026 00:55:42 +0000
Message-ID: <608285.patch.6fe491b15788@nixpkgs.nixlore.dev>
In-Reply-To: <608285@nixpkgs.nixlore.dev>
References: <608285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608285/commits/6fe491b15788fe9a5a7b8b63df9a925aa157c1c0
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/feather-tk/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fe/feather-tk/package.nix b/pkgs/by-name/fe/feather-tk/package.nix
index 06b6259b10bd..1bbba5c42627 100644
--- a/pkgs/by-name/fe/feather-tk/package.nix
+++ b/pkgs/by-name/fe/feather-tk/package.nix
@@ -95,7 +95,10 @@ stdenv.mkDerivation (finalAttrs: {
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
