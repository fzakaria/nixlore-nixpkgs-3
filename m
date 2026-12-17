From: "Lucas Ransan" <lucas@ransan.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] frama-c-l{annotate,uncov}: 0.2.6 -> 0.2.7-beta
Date: Thu, 17 Dec 2026 16:44:52 +0000
Message-ID: <603834.patch.05b8ad6875a2@nixpkgs.nixlore.dev>
In-Reply-To: <603834@nixpkgs.nixlore.dev>
References: <603834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603834/commits/05b8ad6875a2d1ac91b32b42a24eb33a686c4609
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/frama-c-lannotate/default.nix | 4 ++--
 pkgs/development/ocaml-modules/frama-c-luncov/default.nix    | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/frama-c-lannotate/default.nix b/pkgs/development/ocaml-modules/frama-c-lannotate/default.nix
index 9bad21fd2118..bb9278688464 100644
--- a/pkgs/development/ocaml-modules/frama-c-lannotate/default.nix
+++ b/pkgs/development/ocaml-modules/frama-c-lannotate/default.nix
@@ -8,7 +8,7 @@
 
 buildDunePackage (finalAttrs: {
   pname = "frama-c-lannotate";
-  version = "0.2.6";
+  version = "0.2.7-beta";
 
   src = fetchFromGitLab {
     domain = "git.frama-c.com";
@@ -16,7 +16,7 @@ buildDunePackage (finalAttrs: {
     owner = "ltest";
     repo = "lannotate";
     rev = finalAttrs.version;
-    hash = "sha256-F08YrRtRdRZXNfGqdIc0ATOfWN8Kw0RXYY579da9Xuw=";
+    hash = "sha256-3DmFIgAH9uVJAZZeOm/SQH67CNtdpomXNWoEb6r05zg=";
   };
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/frama-c-luncov/default.nix b/pkgs/development/ocaml-modules/frama-c-luncov/default.nix
index 32a4f0c7cf74..465869e91ad8 100644
--- a/pkgs/development/ocaml-modules/frama-c-luncov/default.nix
+++ b/pkgs/development/ocaml-modules/frama-c-luncov/default.nix
@@ -11,7 +11,7 @@
 
 buildDunePackage (finalAttrs: {
   pname = "frama-c-luncov";
-  version = "0.2.6";
+  version = "0.2.7-beta";
 
   src = fetchFromGitLab {
     domain = "git.frama-c.com";
@@ -19,7 +19,7 @@ buildDunePackage (finalAttrs: {
     owner = "ltest";
     repo = "luncov";
     rev = finalAttrs.version;
-    hash = "sha256-rj/JGGr368UlEdtb1yXn9PpkU6fQCdxB8wQ2gIlYmrY=";
+    hash = "sha256-ouAqwGclEzWXB1Em2hwCCHX7b7RZp43wADEOoN7J8oM=";
   };
 
   nativeBuildInputs = [
