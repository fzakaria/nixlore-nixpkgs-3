From: "Nia" <46850780+nyakase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] raycast: 2.16.2.0 -> 2.17.1.0
Date: Wed, 16 Dec 2026 22:51:25 +0000
Message-ID: <603440.patch.d13bc0052861@nixpkgs.nixlore.dev>
In-Reply-To: <603440@nixpkgs.nixlore.dev>
References: <603440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603440/commits/d13bc005286174dc874b1cbb23f4d8ad4cff790c
X-GitHub-Login: nyakase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/raycast/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/raycast/package.nix b/pkgs/by-name/ra/raycast/package.nix
index e01f208e02e6..5d9d5bf1fdd9 100644
--- a/pkgs/by-name/ra/raycast/package.nix
+++ b/pkgs/by-name/ra/raycast/package.nix
@@ -11,15 +11,15 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "raycast";
-  version = "2.16.2.0";
+  version = "2.17.1.0";
 
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchurl {
     name = "Raycast.dmg";
-    url = "https://x-r2.raycast-releases.com/Raycast_2.16.2.0_b0cd0e289c_arm64.dmg";
-    hash = "sha256-cI/bn/9Aj51puzta+9HPc3i195uplwHoZDKMVSC07kg=";
+    url = "https://x-r2.raycast-releases.com/Raycast_2.17.1.0_c8a96094a1_arm64.dmg";
+    hash = "sha256-Ub1WiK13dClIhzFypTgvjSUOJLoeUMSoxRKhruBXmsM=";
   };
 
   dontPatch = true;
