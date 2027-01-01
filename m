From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_012/100]_ocamlPackages.mad:_0.5.3_=E2=86=92_0.5.4?=
Date: Fri, 01 Jan 2027 09:52:07 +0000
Message-ID: <610097.patch.9931f25b5270@nixpkgs.nixlore.dev>
In-Reply-To: <610097@nixpkgs.nixlore.dev>
References: <610097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610097/commits/9931f25b5270e7d5045784594f44980536a2c202
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 698882528095586748ae87808b1c57f6876b8b12)
---
 pkgs/development/ocaml-modules/mad/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/mad/default.nix b/pkgs/development/ocaml-modules/mad/default.nix
index 65478fe093d1..89ff1b212c4a 100644
--- a/pkgs/development/ocaml-modules/mad/default.nix
+++ b/pkgs/development/ocaml-modules/mad/default.nix
@@ -8,15 +8,13 @@
 
 buildDunePackage (finalAttrs: {
   pname = "mad";
-  version = "0.5.3";
-
-  minimalOCamlVersion = "4.06";
+  version = "0.5.4";
 
   src = fetchFromGitHub {
     owner = "savonet";
     repo = "ocaml-mad";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rSFzWyUYTrGL7GvVsY5qKdCXqY/XJQkuBerexG838jc=";
+    hash = "sha256-Zv/yc0206zYPOzR0IJgkQXsyNi9vv1sTToXqBsdbPX8=";
   };
 
   buildInputs = [ dune-configurator ];
