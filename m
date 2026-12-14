From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/3]_ocamlPackages.ocsigen-toolkit:_4.3.0+git-2026-11-01?= =?utf-8?q?_=E2=86=92_5.0.0?=
Date: Mon, 14 Dec 2026 06:27:51 +0000
Message-ID: <602211.patch.03211d79fae3@nixpkgs.nixlore.dev>
In-Reply-To: <602211@nixpkgs.nixlore.dev>
References: <602211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602211/commits/03211d79fae3cb5ecb80ec087ee1eb7b17bd17fb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 12f16032b3b37c9b55b4fd039e5fc38fe725b6a2)
---
 pkgs/development/ocaml-modules/ocsigen-toolkit/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ocsigen-toolkit/default.nix b/pkgs/development/ocaml-modules/ocsigen-toolkit/default.nix
index 4ad206270ad5..e80f30ac0f27 100644
--- a/pkgs/development/ocaml-modules/ocsigen-toolkit/default.nix
+++ b/pkgs/development/ocaml-modules/ocsigen-toolkit/default.nix
@@ -11,13 +11,13 @@
 
 buildDunePackage (finalAttrs: {
   pname = "ocsigen-toolkit";
-  version = "4.3.0+git-2026-11-01";
+  version = "5.0.0";
 
   src = fetchFromGitHub {
     owner = "ocsigen";
     repo = "ocsigen-toolkit";
-    rev = "3866538e5b23e40cb4bcfb4ca180bc27e4194ce1";
-    hash = "sha256-+wSpkNputuWwOS/RKvzqNRNlByxqqWZ+2G4o+CpSvtk=";
+    tag = finalAttrs.version;
+    hash = "sha256-r1Lfc1XNgTntVswFC98vqWY+1AF9/Fj7ETFN7mTrsZM=";
   };
 
   nativeBuildInputs = [
