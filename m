From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] circt: 1.164.0 -> 1.166.1
Date: Thu, 17 Dec 2026 23:45:35 +0000
Message-ID: <604003.patch.bd174ba1c1da@nixpkgs.nixlore.dev>
In-Reply-To: <604003@nixpkgs.nixlore.dev>
References: <604003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604003/commits/bd174ba1c1dad0277642c88ba3f33a80c30a73a6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/circt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ci/circt/package.nix b/pkgs/by-name/ci/circt/package.nix
index d0af75389c01..8323a3cacf0e 100644
--- a/pkgs/by-name/ci/circt/package.nix
+++ b/pkgs/by-name/ci/circt/package.nix
@@ -26,12 +26,12 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "circt";
-  version = "1.164.0";
+  version = "1.166.1";
   src = fetchFromGitHub {
     owner = "llvm";
     repo = "circt";
     tag = "firtool-${finalAttrs.version}";
-    hash = "sha256-ns526rwgRbQBAaYZfFauCa+WCwjoDILK31/eeu+BddY=";
+    hash = "sha256-YqI+jvI8hGy8fzx+763aqKU55uosSFuq3L3E1dasAD4=";
     fetchSubmodules = true;
   };
 
