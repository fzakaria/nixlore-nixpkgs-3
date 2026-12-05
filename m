From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/3]_edn-c:_1.12.0_=E2=86=92_1.12.2?=
Date: Sat, 05 Dec 2026 13:53:58 +0000
Message-ID: <597937.patch.6fc7be3fadcb@nixpkgs.nixlore.dev>
In-Reply-To: <597937@nixpkgs.nixlore.dev>
References: <597937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597937/commits/6fc7be3fadcbcb7889fb4750284d140f8f05e05e
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205135358.k1d_hrIk_JX-7Zf8o9-dH1Nj9X4SNFrALVG3YBYEE6c@z>

---
 pkgs/by-name/ed/edn-c/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ed/edn-c/package.nix b/pkgs/by-name/ed/edn-c/package.nix
index 965ef9dd298a..453407c0e35e 100644
--- a/pkgs/by-name/ed/edn-c/package.nix
+++ b/pkgs/by-name/ed/edn-c/package.nix
@@ -10,14 +10,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "edn.c";
-  version = "1.12.0";
+  version = "1.12.2";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "DotFox";
     repo = "edn.c";
     tag = finalAttrs.version;
-    hash = "sha256-CWVgBXIC7vWN/7oow+ueC7JTjhwk9uYTvnS3huyyw4k=";
+    hash = "sha256-+ASQHUahplIQfeHZqBVVTc0QQ0pcd8dbEUkiR1KSgVA=";
   };
 
   strictDeps = true;
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
-    description = "Fast, zero-copy EDN (Extensible Data Notation) reader and writer written in C11 with SIMD acceleration";
+    description = "C11 library for reading and writing EDN (Extensible Data Notation), the data format used by Clojure";
     license = lib.licenses.mit;
     homepage = "https://github.com/DotFox/edn.c";
     # Upstream says Windows is supported via CMake which we use GNU Make. I
