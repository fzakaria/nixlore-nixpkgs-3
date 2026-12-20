From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yquake2: 8.70 -> 8.80
Date: Sun, 20 Dec 2026 00:52:40 +0000
Message-ID: <604872.patch.691094a89c66@nixpkgs.nixlore.dev>
In-Reply-To: <604872@nixpkgs.nixlore.dev>
References: <604872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604872/commits/691094a89c66e174982b2a2f5d65eb31299b536f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yq/yquake2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/yq/yquake2/package.nix b/pkgs/by-name/yq/yquake2/package.nix
index 2d78031efaac..bbf28e4043fd 100644
--- a/pkgs/by-name/yq/yquake2/package.nix
+++ b/pkgs/by-name/yq/yquake2/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation rec {
   pname = "yquake2";
-  version = "8.70";
+  version = "8.80";
 
   src = fetchFromGitHub {
     owner = "yquake2";
     repo = "yquake2";
     rev = "QUAKE2_${builtins.replaceStrings [ "." ] [ "_" ] version}";
-    sha256 = "sha256-JsLkgQs0xM394B9x8UaddlQFIAD2dKHVnCyqv4UZQ+A=";
+    sha256 = "sha256-/00P7Y0PiOMOuH4XNJuBhtfwCvrWlWrflbn/EPxXKHs=";
   };
 
   postPatch = ''
