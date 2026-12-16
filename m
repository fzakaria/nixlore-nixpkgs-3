From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rocqPackages.micromega-plugin: moved from rocq-community to rocq-prover
Date: Wed, 16 Dec 2026 14:42:37 +0000
Message-ID: <603224.patch.7f8e2439b5d8@nixpkgs.nixlore.dev>
In-Reply-To: <603224@nixpkgs.nixlore.dev>
References: <603224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603224/commits/7f8e2439b5d80343ca6cbc6ff1d28b9a1c076460
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 368359147140d2e3d94e870745249809975b905b)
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
