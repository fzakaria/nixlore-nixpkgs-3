From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] inkscape-extensions.textext: 1.13.0 -> 1.13.1
Date: Thu, 31 Dec 2026 19:51:10 +0000
Message-ID: <609932.patch.faf52ecb333c@nixpkgs.nixlore.dev>
In-Reply-To: <609932@nixpkgs.nixlore.dev>
References: <609932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609932/commits/faf52ecb333c59d735cd4162eba8f48153b3f26f
X-GitHub-Login: bratfizyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/inkscape/extensions/textext/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/inkscape/extensions/textext/default.nix b/pkgs/applications/graphics/inkscape/extensions/textext/default.nix
index fc6aeade3d62..4164c54521ac 100644
--- a/pkgs/applications/graphics/inkscape/extensions/textext/default.nix
+++ b/pkgs/applications/graphics/inkscape/extensions/textext/default.nix
@@ -21,14 +21,14 @@ let
 in
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "textext";
-  version = "1.13.0";
+  version = "1.13.1";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "textext";
     repo = "textext";
     tag = finalAttrs.version;
-    sha256 = "sha256-fEPSpI9uO+r3d5p+gV1XcorYvUPw0sLgG9nHUPeTtYs=";
+    sha256 = "sha256-3sHu0hhQDnvDoHPJjli79VRYIFHDyuIOpDOZA2QJ+B4=";
   };
 
   patches = [
