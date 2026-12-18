From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab-ci-local: 4.77.1 -> 4.78.0
Date: Fri, 18 Dec 2026 17:56:19 +0000
Message-ID: <604328.patch.4a8298c464e3@nixpkgs.nixlore.dev>
In-Reply-To: <604328@nixpkgs.nixlore.dev>
References: <604328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604328/commits/4a8298c464e31ef32f617d86bbf1cc6250ef68da
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitlab-ci-local/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitlab-ci-local/package.nix b/pkgs/by-name/gi/gitlab-ci-local/package.nix
index d9a4e608b5f7..f927ad7f9c5b 100644
--- a/pkgs/by-name/gi/gitlab-ci-local/package.nix
+++ b/pkgs/by-name/gi/gitlab-ci-local/package.nix
@@ -15,13 +15,13 @@
 
 let
   pname = "gitlab-ci-local";
-  version = "4.77.1";
+  version = "4.78.0";
 
   src = fetchFromGitHub {
     owner = "firecow";
     repo = "gitlab-ci-local";
     rev = version;
-    hash = "sha256-mjzXwN6DsI0V9sBjWYOCpjbLevjSMwEj1qWEFd4Dylo=";
+    hash = "sha256-yOZgEX1ETUPmZAygV36auxzpUpMZCEMAf+TssH06nXU=";
   };
 
   node_modules = stdenv.mkDerivation {
@@ -57,7 +57,7 @@ let
       runHook postInstall
     '';
 
-    outputHash = "sha256-umGz1tqzNmQxa/KfDEgQne62u7IQzNNrkFC0aLbpNdQ=";
+    outputHash = "sha256-J7JpjojLdWK2uJRJ5ut0yPvIOvITS0I5U7CO7BHey7Q=";
 
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
