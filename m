From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qpdf: 12.4.2 -> 12.4.3
Date: Sat, 05 Dec 2026 20:30:11 +0000
Message-ID: <598094.patch.d3d6978ee32d@nixpkgs.nixlore.dev>
In-Reply-To: <598094@nixpkgs.nixlore.dev>
References: <598094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598094/commits/d3d6978ee32d26c65fb157b3f14f89d7f421c5d3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qp/qpdf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qp/qpdf/package.nix b/pkgs/by-name/qp/qpdf/package.nix
index 5e952ce9a83f..d4a374747399 100644
--- a/pkgs/by-name/qp/qpdf/package.nix
+++ b/pkgs/by-name/qp/qpdf/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qpdf";
-  version = "12.4.2";
+  version = "12.4.3";
 
   src = fetchFromGitHub {
     owner = "qpdf";
     repo = "qpdf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-57zplmLTWz+SRgIrE/rowQF+QppPyCYRTvLsXimpdWc=";
+    hash = "sha256-tbuJFs6vcWAK7bT4j0t5jlPf/sylWgC/WLRJHaIpKjs=";
   };
 
   outputs = [
