From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/76] gitlab-ci-local: 4.78.0 -> 4.79.1
Date: Thu, 19 Nov 2026 16:45:22 +0000
Message-ID: <590520.patch.be51f5b1d477@nixpkgs.nixlore.dev>
In-Reply-To: <590520@nixpkgs.nixlore.dev>
References: <590520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590520/commits/be51f5b1d4779966e533482f5925b29a776746d1
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitlab-ci-local/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitlab-ci-local/package.nix b/pkgs/by-name/gi/gitlab-ci-local/package.nix
index f927ad7f9c5b..81112319fd36 100644
--- a/pkgs/by-name/gi/gitlab-ci-local/package.nix
+++ b/pkgs/by-name/gi/gitlab-ci-local/package.nix
@@ -15,13 +15,13 @@
 
 let
   pname = "gitlab-ci-local";
-  version = "4.78.0";
+  version = "4.79.1";
 
   src = fetchFromGitHub {
     owner = "firecow";
     repo = "gitlab-ci-local";
     rev = version;
-    hash = "sha256-yOZgEX1ETUPmZAygV36auxzpUpMZCEMAf+TssH06nXU=";
+    hash = "sha256-KGrCCQ1PluybQ1GyhEMGGzGH05BMdp+w3EN6M1FacCU=";
   };
 
   node_modules = stdenv.mkDerivation {
@@ -57,7 +57,7 @@ let
       runHook postInstall
     '';
 
-    outputHash = "sha256-J7JpjojLdWK2uJRJ5ut0yPvIOvITS0I5U7CO7BHey7Q=";
+    outputHash = "sha256-axxfjo3xCmb06F4TDz1QUt6iyI+Srr24jQMdR4UfZzk=";
 
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
