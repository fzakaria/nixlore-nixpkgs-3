From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ladspa: 0.2.2 -> 0.2.3
Date: Thu, 24 Dec 2026 19:52:03 +0000
Message-ID: <607010.patch.86579147e880@nixpkgs.nixlore.dev>
In-Reply-To: <607010@nixpkgs.nixlore.dev>
References: <607010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607010/commits/86579147e880afbba037ae19135782538eeb8218
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ladspa/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ladspa/default.nix b/pkgs/development/ocaml-modules/ladspa/default.nix
index 0d7a8dc46e82..68736d229b3f 100644
--- a/pkgs/development/ocaml-modules/ladspa/default.nix
+++ b/pkgs/development/ocaml-modules/ladspa/default.nix
@@ -8,13 +8,13 @@
 
 buildDunePackage (finalAttrs: {
   pname = "ladspa";
-  version = "0.2.2";
+  version = "0.2.3";
 
   src = fetchFromGitHub {
     owner = "savonet";
     repo = "ocaml-ladspa";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-f31J9mdr7GDAUq7Fu4at2jf8wxgcK7X9vyp9JZ2NA/k=";
+    hash = "sha256-BE0q9qh4vyQVO5pgm02Syj6Km5HMppeKPEeYKa1cSsY=";
   };
 
   buildInputs = [ dune-configurator ];
