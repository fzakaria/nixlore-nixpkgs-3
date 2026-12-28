From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] retroarch-assets: 1.22.0-unstable-2026-12-13 -> 1.22.0-unstable-2026-12-16
Date: Mon, 28 Dec 2026 14:04:17 +0000
Message-ID: <608501.patch.af75332740c9@nixpkgs.nixlore.dev>
In-Reply-To: <608501@nixpkgs.nixlore.dev>
References: <608501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608501/commits/af75332740c9c1d9fdbcc34d9bc1ce43f5da8476
X-GitHub-Login: r-ryantm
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
