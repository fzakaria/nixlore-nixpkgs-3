From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] rocqPackages.micromega-plugin: moved from rocq-community to rocq-prover
Date: Sat, 21 Nov 2026 12:31:33 +0000
Message-ID: <591265.patch.368359147140@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/368359147140d2e3d94e870745249809975b905b
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocq-modules/micromega-plugin/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/rocq-modules/micromega-plugin/default.nix b/pkgs/development/rocq-modules/micromega-plugin/default.nix
index 4e16cfa29310..94079f3b1c03 100644
--- a/pkgs/development/rocq-modules/micromega-plugin/default.nix
+++ b/pkgs/development/rocq-modules/micromega-plugin/default.nix
@@ -7,7 +7,7 @@
 
 mkRocqDerivation {
   pname = "micromega-plugin";
-  owner = "rocq-community";
+  owner = "rocq-prover";
   inherit version;
   defaultVersion =
     let
