From: "VuiMuich" <vuimuich@quantentunnel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] djv: add vuimuich to maintainers
Date: Mon, 28 Dec 2026 00:55:41 +0000
Message-ID: <608285.patch.386a822abd7d@nixpkgs.nixlore.dev>
In-Reply-To: <608285@nixpkgs.nixlore.dev>
References: <608285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608285/commits/386a822abd7dba232530b14df5289b398d994351
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dj/djv/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/dj/djv/package.nix b/pkgs/by-name/dj/djv/package.nix
index 9d6b9d156ca0..873afcd6c1db 100644
--- a/pkgs/by-name/dj/djv/package.nix
+++ b/pkgs/by-name/dj/djv/package.nix
@@ -80,7 +80,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Professional review software for VFX, animation, and film production";
     homepage = "https://darbyjohnston.github.io/DJV/";
     platforms = with lib.platforms; linux ++ darwin;
-    maintainers = with lib.maintainers; [ blitz ];
+    maintainers = with lib.maintainers; [
+      blitz
+      vuimuich
+    ];
     license = lib.licenses.bsd3;
     mainProgram = "djv";
   };
