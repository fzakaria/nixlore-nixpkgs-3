From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] khronos-ocl-icd-loader: 2026.05.29 -> 2026.12.21
Date: Wed, 23 Dec 2026 12:43:20 +0000
Message-ID: <606397.patch.e8d388142759@nixpkgs.nixlore.dev>
In-Reply-To: <606397@nixpkgs.nixlore.dev>
References: <606397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606397/commits/e8d388142759cc0180a556838577e8bbb4405250
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kh/khronos-ocl-icd-loader/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kh/khronos-ocl-icd-loader/package.nix b/pkgs/by-name/kh/khronos-ocl-icd-loader/package.nix
index f36cfa1fa910..0de4850bfd62 100644
--- a/pkgs/by-name/kh/khronos-ocl-icd-loader/package.nix
+++ b/pkgs/by-name/kh/khronos-ocl-icd-loader/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "opencl-icd-loader";
-  version = "2026.05.29";
+  version = "2026.12.21";
 
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "OpenCL-ICD-Loader";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-PUfYCf2+0i+SatQerehPv97LOTDlBsQAmtHFX97UGzo=";
+    hash = "sha256-d/Zlw3bGsLbSLEhU5Xi3jPAddJXJGiGETzeO1rU0Ywc=";
   };
 
   nativeBuildInputs = [ cmake ];
