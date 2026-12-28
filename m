From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpb: 1.12.0 -> 1.12.1
Date: Mon, 28 Dec 2026 23:10:00 +0000
Message-ID: <608709.patch.a413aefc680f@nixpkgs.nixlore.dev>
In-Reply-To: <608709@nixpkgs.nixlore.dev>
References: <608709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608709/commits/a413aefc680ffcf6237de0b934aa6f92aaa034af
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mp/mpb/package.nix b/pkgs/by-name/mp/mpb/package.nix
index f92f7bfeeadf..4234107aab03 100644
--- a/pkgs/by-name/mp/mpb/package.nix
+++ b/pkgs/by-name/mp/mpb/package.nix
@@ -19,13 +19,13 @@ assert !lapack.isILP64;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mpb";
-  version = "1.12.0";
+  version = "1.12.1";
 
   src = fetchFromGitHub {
     owner = "NanoComp";
     repo = "mpb";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-naxVKD7pxefb/ht5Pa4e/T9eDzlZ0raNYPSvKNaZUn8=";
+    hash = "sha256-aNNFCBJzBgC50DJDlHFipNejRIeJCFo2Or4icWCUZyk=";
   };
 
   nativeBuildInputs = [
