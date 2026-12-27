From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openpgp-card-tools: 0.11.16 -> 0.11.17
Date: Sun, 27 Dec 2026 08:26:25 +0000
Message-ID: <607958.patch.ac41c99a3e79@nixpkgs.nixlore.dev>
In-Reply-To: <607958@nixpkgs.nixlore.dev>
References: <607958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607958/commits/ac41c99a3e791d6ff11cddae05ecddcc498a66c0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openpgp-card-tools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openpgp-card-tools/package.nix b/pkgs/by-name/op/openpgp-card-tools/package.nix
index a3589ce1f98c..2ca728a513a3 100644
--- a/pkgs/by-name/op/openpgp-card-tools/package.nix
+++ b/pkgs/by-name/op/openpgp-card-tools/package.nix
@@ -14,16 +14,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "openpgp-card-tools";
-  version = "0.11.16";
+  version = "0.11.17";
 
   src = fetchFromCodeberg {
     owner = "openpgp-card";
     repo = "openpgp-card-tools";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-JxWCLJcxYVJ85OqJQUjCqmaUuTzcuVVVLBURC16X/Yw=";
+    hash = "sha256-L2564O9WSa1jjd84vgfz0OfX5wLS0feyvKGnQamZFYw=";
   };
 
-  cargoHash = "sha256-VbFPduOLLrAvmsBWGU1SfTYsGLwTero7hNavU32S5kU=";
+  cargoHash = "sha256-6+bVVFYtHMIdJl1p5DYU71ltO2JnN+PBJQ7fTvFMYJ8=";
 
   nativeBuildInputs = [
     installShellFiles
