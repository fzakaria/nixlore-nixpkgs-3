From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xeus: 6.1.0 -> 7.0.0
Date: Tue, 25 Nov 2025 13:58:48 +0000
Message-ID: <464942.patch.0e31f50bbda7@nixpkgs.nixlore.dev>
In-Reply-To: <464942@nixpkgs.nixlore.dev>
References: <464942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464942/commits/0e31f50bbda70a8092fe67230a8bfb318c3cc328
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xe/xeus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xe/xeus/package.nix b/pkgs/by-name/xe/xeus/package.nix
index 093a6e1aa7a7..d9b19b5be165 100644
--- a/pkgs/by-name/xe/xeus/package.nix
+++ b/pkgs/by-name/xe/xeus/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xeus";
-  version = "6.1.0";
+  version = "7.0.0";
 
   src = fetchFromGitHub {
     owner = "jupyter-xeus";
     repo = "xeus";
     tag = finalAttrs.version;
-    hash = "sha256-ZEvDcQWPCF40wRXYbrzzBgb6JDqAqH3Nt2v4VBgO/8Y=";
+    hash = "sha256-h4+3dHtg0grmls1o/suU9yPX3tFIZLChJLj5JoLbkyw=";
   };
 
   nativeBuildInputs = [
