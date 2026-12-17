From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] circt: 1.164.0 -> 1.166.0
Date: Thu, 17 Dec 2026 23:45:35 +0000
Message-ID: <604003.patch.59875c810998@nixpkgs.nixlore.dev>
In-Reply-To: <604003@nixpkgs.nixlore.dev>
References: <604003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604003/commits/59875c810998cb52f0455ae500dadce80a320f89
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/circt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ci/circt/package.nix b/pkgs/by-name/ci/circt/package.nix
index d0af75389c01..d0618bfdf01d 100644
--- a/pkgs/by-name/ci/circt/package.nix
+++ b/pkgs/by-name/ci/circt/package.nix
@@ -26,12 +26,12 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "circt";
-  version = "1.164.0";
+  version = "1.166.0";
   src = fetchFromGitHub {
     owner = "llvm";
     repo = "circt";
     tag = "firtool-${finalAttrs.version}";
-    hash = "sha256-ns526rwgRbQBAaYZfFauCa+WCwjoDILK31/eeu+BddY=";
+    hash = "sha256-ygFTlwpA+ivpjgwq6P5ZxQdhEjCipel4rGtvEH9RDKs=";
     fetchSubmodules = true;
   };
 
