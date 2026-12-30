From: "Sergei Zimmerman" <sergei@zimmerman.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {opencl-headers,opencl-clhpp,khronos-ocl-icd-loader}: 2026.05.29 -> 2026.12.21
Date: Wed, 30 Dec 2026 14:29:46 +0000
Message-ID: <609455.patch.cb091c5d4ecd@nixpkgs.nixlore.dev>
In-Reply-To: <609455@nixpkgs.nixlore.dev>
References: <609455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609455/commits/cb091c5d4ecddec415807b3df74885996e4b494b
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kh/khronos-ocl-icd-loader/package.nix | 4 ++--
 pkgs/by-name/op/opencl-clhpp/package.nix           | 4 ++--
 pkgs/by-name/op/opencl-headers/package.nix         | 4 ++--
 3 files changed, 6 insertions(+), 6 deletions(-)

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
diff --git a/pkgs/by-name/op/opencl-clhpp/package.nix b/pkgs/by-name/op/opencl-clhpp/package.nix
index 2e1459f9125f..96a114d65dee 100644
--- a/pkgs/by-name/op/opencl-clhpp/package.nix
+++ b/pkgs/by-name/op/opencl-clhpp/package.nix
@@ -12,14 +12,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "opencl-clhpp";
-  version = "2026.05.29";
+  version = "2026.12.21";
 
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "OpenCL-CLHPP";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    sha256 = "sha256-VrI6cufrIXUizV2exKnQ5B1zjKzWsX5imp3ON39BkSw=";
+    sha256 = "sha256-6tR+Btf1LgDxlFsBtvo/mt0dwrJ4+ciKckT4EHEsn7M=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/op/opencl-headers/package.nix b/pkgs/by-name/op/opencl-headers/package.nix
index 0cdb87d54ce9..76d7447b4815 100644
--- a/pkgs/by-name/op/opencl-headers/package.nix
+++ b/pkgs/by-name/op/opencl-headers/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "opencl-headers";
-  version = "2026.05.29";
+  version = "2026.12.21";
 
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "OpenCL-Headers";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qL8lFtjj+rYTsNz9RALx3pIlugAkcwclbGW7VIiijXk=";
+    hash = "sha256-tcN4xo/Es69uVBuGh0mDslPHJ/RpTzQBubK5cY87/og=";
   };
 
   nativeBuildInputs = [ cmake ];
