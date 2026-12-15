From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fast-float: 8.4.0 -> 9.0.0
Date: Tue, 15 Dec 2026 00:14:54 +0000
Message-ID: <602581.patch.8a77cd222911@nixpkgs.nixlore.dev>
In-Reply-To: <602581@nixpkgs.nixlore.dev>
References: <602581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602581/commits/8a77cd22291159bc86628c6355d303504c7e1f02
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fast-float/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/fast-float/package.nix b/pkgs/by-name/fa/fast-float/package.nix
index e7659e9ec0de..968604bc54f4 100644
--- a/pkgs/by-name/fa/fast-float/package.nix
+++ b/pkgs/by-name/fa/fast-float/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fast-float";
-  version = "8.4.0";
+  version = "9.0.0";
 
   src = fetchFromGitHub {
     owner = "fastfloat";
     repo = "fast_float";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-5mnviVbaZfgLeAYp+W0O62brjzOCVTADFlXzSx+ofgs=";
+    hash = "sha256-w818sqYvw5Ja9TNaa25gcnD98keeYtrIozrkuSEyMMs=";
   };
 
   nativeBuildInputs = [ cmake ];
