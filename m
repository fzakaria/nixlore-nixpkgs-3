From: "kinnrai" <me@kinnrai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] aerospace: add kinnrai to maintainers
Date: Tue, 29 Dec 2026 12:39:47 +0000
Message-ID: <608917.patch.33d5a30937b3@nixpkgs.nixlore.dev>
In-Reply-To: <608917@nixpkgs.nixlore.dev>
References: <608917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608917/commits/33d5a30937b31b08ec3fd80fa49e428be22edcee
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ae/aerospace/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ae/aerospace/package.nix b/pkgs/by-name/ae/aerospace/package.nix
index 9bdabc913321..afc51089d28f 100644
--- a/pkgs/by-name/ae/aerospace/package.nix
+++ b/pkgs/by-name/ae/aerospace/package.nix
@@ -59,7 +59,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/nikitabobko/AeroSpace";
     description = "i3-like tiling window manager for macOS";
     platforms = lib.platforms.darwin;
-    maintainers = with lib.maintainers; [ alexandru0-dev ];
+    maintainers = with lib.maintainers; [
+      alexandru0-dev
+      kinnrai
+    ];
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
   };
 })
