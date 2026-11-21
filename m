From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] cornucopia: 1.0.1 -> 1.1.0
Date: Sat, 21 Nov 2026 12:32:15 +0000
Message-ID: <591265.patch.2cfc74e213a1@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/2cfc74e213a1346ebaee233267d5693f8fa07a85
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cornucopia/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cornucopia/package.nix b/pkgs/by-name/co/cornucopia/package.nix
index 31a0fbca9087..3314bbb0b47f 100644
--- a/pkgs/by-name/co/cornucopia/package.nix
+++ b/pkgs/by-name/co/cornucopia/package.nix
@@ -8,17 +8,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cornucopia";
-  version = "1.0.1";
+  version = "1.1.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "cornucopia-rs";
     repo = "cornucopia";
     tag = "cornucopia-v${finalAttrs.version}";
-    hash = "sha256-dmIodvHxnSgjLXFIzP6Oo2e/EOqkuT3JjMKZn0ka200=";
+    hash = "sha256-e4J8pF4L11DnAnCSfG3tMR0+NmHzIcR4Cvzb0or5j7I=";
   };
 
-  cargoHash = "sha256-kuxjjCNrjbmlbB6sCa9NHCV5ooC1SwqbasIe0Igottc=";
+  cargoHash = "sha256-rh66lvqWlJlCqJhEoQLvclORpLAEdkQrDZZn9qLENZI=";
 
   cargoBuildFlags = [ "--package=cornucopia" ];
 
