From: "Nia" <46850780+nyakase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] raycast: 2.17.1.0 -> 2.18.1.0
Date: Sat, 19 Dec 2026 00:12:18 +0000
Message-ID: <604456.patch.b21cc5fe8a4e@nixpkgs.nixlore.dev>
In-Reply-To: <604456@nixpkgs.nixlore.dev>
References: <604456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604456/commits/b21cc5fe8a4e1c7f4c68050f3dbb152ac1adbe48
X-GitHub-Login: nyakase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/raycast/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/raycast/package.nix b/pkgs/by-name/ra/raycast/package.nix
index 5d9d5bf1fdd9..19368d75757f 100644
--- a/pkgs/by-name/ra/raycast/package.nix
+++ b/pkgs/by-name/ra/raycast/package.nix
@@ -11,15 +11,15 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "raycast";
-  version = "2.17.1.0";
+  version = "2.18.1.0";
 
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchurl {
     name = "Raycast.dmg";
-    url = "https://x-r2.raycast-releases.com/Raycast_2.17.1.0_c8a96094a1_arm64.dmg";
-    hash = "sha256-Ub1WiK13dClIhzFypTgvjSUOJLoeUMSoxRKhruBXmsM=";
+    url = "https://x-r2.raycast-releases.com/Raycast_2.18.1.0_cb8091f1e1_arm64.dmg";
+    hash = "sha256-jG2LjgPTtmufHK2b2ctKueFoRuw+F92xJVdiwrqTNp0=";
   };
 
   dontPatch = true;
