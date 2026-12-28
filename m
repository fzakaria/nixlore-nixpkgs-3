From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] fast-float: 8.4.0 -> 9.0.2
Date: Mon, 28 Dec 2026 00:54:42 +0000
Message-ID: <608285.patch.f1575c2f7ed2@nixpkgs.nixlore.dev>
In-Reply-To: <608285@nixpkgs.nixlore.dev>
References: <608285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608285/commits/f1575c2f7ed2408cc0118ef69660fba61c5cb353
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fast-float/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/fast-float/package.nix b/pkgs/by-name/fa/fast-float/package.nix
index e7659e9ec0de..0716fd82c909 100644
--- a/pkgs/by-name/fa/fast-float/package.nix
+++ b/pkgs/by-name/fa/fast-float/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fast-float";
-  version = "8.4.0";
+  version = "9.0.2";
 
   src = fetchFromGitHub {
     owner = "fastfloat";
     repo = "fast_float";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-5mnviVbaZfgLeAYp+W0O62brjzOCVTADFlXzSx+ofgs=";
+    hash = "sha256-s4ReDfHGEoxGAR+le3apeWB+hXPWlUODeNM4XhHrVX0=";
   };
 
   nativeBuildInputs = [ cmake ];
