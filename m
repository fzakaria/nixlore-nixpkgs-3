From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unshield: 1.6.2 -> 1.7.0
Date: Sun, 27 Dec 2026 21:57:41 +0000
Message-ID: <608235.patch.c43401a67dca@nixpkgs.nixlore.dev>
In-Reply-To: <608235@nixpkgs.nixlore.dev>
References: <608235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608235/commits/c43401a67dca0b5154d553419b603239dad0baff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unshield/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unshield/package.nix b/pkgs/by-name/un/unshield/package.nix
index 6bb94d4a29ec..4b5925f01886 100644
--- a/pkgs/by-name/un/unshield/package.nix
+++ b/pkgs/by-name/un/unshield/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "unshield";
-  version = "1.6.2";
+  version = "1.7.0";
 
   src = fetchFromGitHub {
     owner = "twogood";
     repo = "unshield";
     rev = finalAttrs.version;
-    sha256 = "sha256-CYlrPwNPneJIwvQCnzyfi6MZiXoflMDfUDCRL79+yBk=";
+    sha256 = "sha256-DaYAHWUiHvIBJToe5lrkHLnX3XPq6c472LZ31Wck6o0=";
   };
 
   nativeBuildInputs = [ cmake ];
