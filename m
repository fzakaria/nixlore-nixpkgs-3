From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.mm: 0.8.6 -> 0.8.8
Date: Tue, 29 Sep 2026 08:21:14 +0000
Message-ID: <568177.patch.2fc688adea74@nixpkgs.nixlore.dev>
In-Reply-To: <568177@nixpkgs.nixlore.dev>
References: <568177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568177/commits/2fc688adea74b429743f03a2eca7aad2a7527785
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/mm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/mm/default.nix b/pkgs/development/ocaml-modules/mm/default.nix
index 44ba079d3105..546a94ea3235 100644
--- a/pkgs/development/ocaml-modules/mm/default.nix
+++ b/pkgs/development/ocaml-modules/mm/default.nix
@@ -12,7 +12,7 @@
 
 buildDunePackage (finalAttrs: {
   pname = "mm";
-  version = "0.8.6";
+  version = "0.8.8";
 
   duneVersion = "3";
 
@@ -22,7 +22,7 @@ buildDunePackage (finalAttrs: {
     owner = "savonet";
     repo = "ocaml-mm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ME6Naza7OvZ/63zEjrPeKq5JwMoMfV2fpkCuZdtCZ/c=";
+    hash = "sha256-Ty0ACc4YOIn+yHHVg5A6tT3IyEDX7iAPtopqCCMNaZQ=";
   };
 
   buildInputs = [ dune-configurator ];
