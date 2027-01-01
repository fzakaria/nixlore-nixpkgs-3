From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.x509: 1.2.1 -> 1.3.0
Date: Fri, 01 Jan 2027 21:21:27 +0000
Message-ID: <610298.patch.16ccc3c53512@nixpkgs.nixlore.dev>
In-Reply-To: <610298@nixpkgs.nixlore.dev>
References: <610298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610298/commits/16ccc3c5351274ada0203b9f0efbfda2964978e5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/x509/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/x509/default.nix b/pkgs/development/ocaml-modules/x509/default.nix
index 37b707e9a487..e46ec89a0828 100644
--- a/pkgs/development/ocaml-modules/x509/default.nix
+++ b/pkgs/development/ocaml-modules/x509/default.nix
@@ -19,11 +19,11 @@
 
 buildDunePackage (finalAttrs: {
   pname = "x509";
-  version = "1.2.1";
+  version = "1.3.0";
 
   src = fetchurl {
     url = "https://github.com/mirleft/ocaml-x509/releases/download/v${finalAttrs.version}/x509-${finalAttrs.version}.tbz";
-    hash = "sha256-ZFWS+asETNpbVi0QO5sPiGvHtTaz2ks40/QdjhNUPME=";
+    hash = "sha256-GSHGSdihVd/pGXt/SkqnjJj4kw2/QwPH730hvPA+sx4=";
   };
 
   checkInputs = [ alcotest ];
