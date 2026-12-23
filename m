From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ripmime: 1.4.1.0 -> 1.4.1.1
Date: Wed, 23 Dec 2026 02:49:51 +0000
Message-ID: <606249.patch.d46a72a0752a@nixpkgs.nixlore.dev>
In-Reply-To: <606249@nixpkgs.nixlore.dev>
References: <606249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606249/commits/d46a72a0752adf5d4ae88614f25f70be12df81a0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/ripmime/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ri/ripmime/package.nix b/pkgs/by-name/ri/ripmime/package.nix
index ab0570aa0dcf..a2ba0bc18e13 100644
--- a/pkgs/by-name/ri/ripmime/package.nix
+++ b/pkgs/by-name/ri/ripmime/package.nix
@@ -6,12 +6,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ripmime";
-  version = "1.4.1.0";
+  version = "1.4.1.1";
   src = fetchFromGitHub {
     owner = "inflex";
     repo = "ripMIME";
     tag = "${finalAttrs.version}";
-    hash = "sha256-D05cz10NTkgc+d3BzUvEkrmMGV/iw4r6m6tizc5TmaI=";
+    hash = "sha256-Sba5fdyzWXtN0zfQehVecE+rVrnId7EMDh1ujNn5wHM=";
   };
 
   preInstall = ''
