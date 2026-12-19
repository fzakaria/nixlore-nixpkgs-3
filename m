From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texturepacker: 9.0.0 -> 9.1.0
Date: Sat, 19 Dec 2026 01:41:11 +0000
Message-ID: <604471.patch.0494d1f99cb0@nixpkgs.nixlore.dev>
In-Reply-To: <604471@nixpkgs.nixlore.dev>
References: <604471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604471/commits/0494d1f99cb040c847e2913d5dd9a5d0327341d8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/texturepacker/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/texturepacker/package.nix b/pkgs/by-name/te/texturepacker/package.nix
index 882f7a7ccc75..35f214e2ce29 100644
--- a/pkgs/by-name/te/texturepacker/package.nix
+++ b/pkgs/by-name/te/texturepacker/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "texturepacker";
-  version = "9.0.0";
+  version = "9.1.0";
 
   src = fetchurl {
     url = "https://www.codeandweb.com/download/texturepacker/${finalAttrs.version}/TexturePacker-${finalAttrs.version}.deb";
-    hash = "sha256-PMzRYfRflI9E1fDtLuTNNm2lgeDmi9VzFTYIK7WxjKU=";
+    hash = "sha256-x1WSxsHh9LsSWnWdrKu8uzvLdA/O0pjHIkrhNLoJWIg=";
   };
 
   nativeBuildInputs = [
