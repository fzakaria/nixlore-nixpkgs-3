From: "Dilshad" <a-rustacean@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] betterdisplay: 5.2.1 -> 5.4.2
Date: Thu, 24 Dec 2026 14:50:34 +0000
Message-ID: <606945.patch.1fcc9bbec1b7@nixpkgs.nixlore.dev>
In-Reply-To: <606945@nixpkgs.nixlore.dev>
References: <606945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606945/commits/1fcc9bbec1b7588e7fc36af2f88fd762419f437f
X-GitHub-Login: a-rustacean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/betterdisplay/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/be/betterdisplay/package.nix b/pkgs/by-name/be/betterdisplay/package.nix
index 2039872add89..923f8e661fc8 100644
--- a/pkgs/by-name/be/betterdisplay/package.nix
+++ b/pkgs/by-name/be/betterdisplay/package.nix
@@ -11,11 +11,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "betterdisplay";
-  version = "5.2.1";
+  version = "5.4.2";
 
   src = fetchurl {
     url = "https://github.com/waydabber/BetterDisplay/releases/download/v${finalAttrs.version}/BetterDisplay-v${finalAttrs.version}.dmg";
-    hash = "sha256-th9vFtU2qOuY8/aHP6plsPjI2MA/WtMU8q3fYwBhcQw=";
+    hash = "sha256-sliTFaLTh1HsJsaM3B/+yRnJ/Q49xP9e5d4Y81lNNLo=";
   };
 
   dontPatch = true;
