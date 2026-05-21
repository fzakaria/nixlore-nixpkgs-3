From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uutils-hostname: 0-unstable-2026-05-12 -> 0-unstable-2026-12-09
Date: Thu, 21 May 2026 16:43:58 +0000
Message-ID: <522717.patch.cc0058f0c139@nixpkgs.nixlore.dev>
In-Reply-To: <522717@nixpkgs.nixlore.dev>
References: <522717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522717/commits/cc0058f0c1396ed16dcaf52efaad70d391aca135
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uu/uutils-hostname/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/uu/uutils-hostname/package.nix b/pkgs/by-name/uu/uutils-hostname/package.nix
index f7cd423ec8e4..d9cc48f91904 100644
--- a/pkgs/by-name/uu/uutils-hostname/package.nix
+++ b/pkgs/by-name/uu/uutils-hostname/package.nix
@@ -7,18 +7,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "uutils-hostname";
-  version = "0-unstable-2026-05-12";
+  version = "0-unstable-2026-12-09";
 
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "uutils";
     repo = "hostname";
-    rev = "e249b7e976b31116b90531672e7b3e414d599345";
-    hash = "sha256-SU/Tm8Q/+AKvf+O+tERGBlVMgifwByg6dQpZCcENYXo=";
+    rev = "4521363fed3aefc6133ae6171044a4283b432a42";
+    hash = "sha256-RPU+ieZJ7U4n/AyhkNLwREtpDBsGrIJsLD9gf3yxBM0=";
   };
 
-  cargoHash = "sha256-WlXYGvzbdcGb7qWB3L00oJpMZROmKq6zDrtSj6OwtYA=";
+  cargoHash = "sha256-rqkKE2bNIQrclGpnmERZAn9eFSIZndlrfusGLdVnWfY=";
 
   cargoBuildFlags = [ "--package=uu_hostname" ];
 
