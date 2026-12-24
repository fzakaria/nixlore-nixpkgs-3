From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.lame: 0.3.7 -> 0.3.8
Date: Thu, 24 Dec 2026 19:47:30 +0000
Message-ID: <607008.patch.85ff06159ffd@nixpkgs.nixlore.dev>
In-Reply-To: <607008@nixpkgs.nixlore.dev>
References: <607008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607008/commits/85ff06159ffdd77f282ef678beca22d2a64aa279
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/lame/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/lame/default.nix b/pkgs/development/ocaml-modules/lame/default.nix
index 5070cfd9c39d..4ba733d0e086 100644
--- a/pkgs/development/ocaml-modules/lame/default.nix
+++ b/pkgs/development/ocaml-modules/lame/default.nix
@@ -9,7 +9,7 @@
 
 buildDunePackage (finalAttrs: {
   pname = "lame";
-  version = "0.3.7";
+  version = "0.3.8";
 
   minimalOCamlVersion = "4.06";
 
@@ -17,7 +17,7 @@ buildDunePackage (finalAttrs: {
     owner = "savonet";
     repo = "ocaml-lame";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/ZzoGFQQrBf17TaBPSFDQ1yHaQnva56YLmscOacrKBI=";
+    hash = "sha256-B+eTpr/OtY64xXkxrWEkVLoEZfQ5QT/DvxcJxIhqrdU=";
   };
 
   nativeBuildInputs = [ pkg-config ];
