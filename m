From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/52] retroarch-assets: 1.22.0-unstable-2026-12-13 -> 1.22.0-unstable-2026-12-16
Date: Sun, 04 Oct 2026 18:44:30 +0000
Message-ID: <570239.patch.16e452d04644@nixpkgs.nixlore.dev>
In-Reply-To: <570239@nixpkgs.nixlore.dev>
References: <570239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570239/commits/16e452d04644be89e4e017a367d15c34b0237568
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/retroarch-assets/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/retroarch-assets/package.nix b/pkgs/by-name/re/retroarch-assets/package.nix
index e745b1477390..9768ba1c2c12 100644
--- a/pkgs/by-name/re/retroarch-assets/package.nix
+++ b/pkgs/by-name/re/retroarch-assets/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "retroarch-assets";
-  version = "1.22.0-unstable-2026-12-13";
+  version = "1.22.0-unstable-2026-12-16";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "retroarch-assets";
-    rev = "db933ee9290ddb6d4c599d9aa7240643292413a7";
-    hash = "sha256-3NOuBcNhO4nQUG1rRo+2yelLfLEo48O4cRRqgpbnnU0=";
+    rev = "dd61d066d981ee34a7dc9ca56d98b78dcaa30855";
+    hash = "sha256-92lqziyDDu1SIenM2gvMqN4VGiF+DEZ8cGpdzhiZLLk=";
   };
 
   makeFlags = [
