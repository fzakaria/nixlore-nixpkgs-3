From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] retroarch-assets: 1.22.0-unstable-2026-11-09 -> 1.22.0-unstable-2026-12-13
Date: Wed, 16 Dec 2026 11:41:05 +0000
Message-ID: <603159.patch.276238179287@nixpkgs.nixlore.dev>
In-Reply-To: <603159@nixpkgs.nixlore.dev>
References: <603159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603159/commits/276238179287ced8f706c9857e1541776dc22a0a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/retroarch-assets/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/retroarch-assets/package.nix b/pkgs/by-name/re/retroarch-assets/package.nix
index 440a6ca7c760..e745b1477390 100644
--- a/pkgs/by-name/re/retroarch-assets/package.nix
+++ b/pkgs/by-name/re/retroarch-assets/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "retroarch-assets";
-  version = "1.22.0-unstable-2026-11-09";
+  version = "1.22.0-unstable-2026-12-13";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "retroarch-assets";
-    rev = "8c918e2872482139273374ef4cc6c7aff34d7585";
-    hash = "sha256-QvhaUhBb8kjhd4AqzhQqFEOAksl13IkiPeOlkdKR630=";
+    rev = "db933ee9290ddb6d4c599d9aa7240643292413a7";
+    hash = "sha256-3NOuBcNhO4nQUG1rRo+2yelLfLEo48O4cRRqgpbnnU0=";
   };
 
   makeFlags = [
