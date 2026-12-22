From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.mypy-boto3-route53resolver: 1.45.0 -> 1.45.6
Date: Tue, 22 Dec 2026 16:43:02 +0000
Message-ID: <606026.patch.8ad2382601fa@nixpkgs.nixlore.dev>
In-Reply-To: <606026@nixpkgs.nixlore.dev>
References: <606026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606026/commits/8ad2382601fa30a0109813a0697137f562c218d3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 5b7c9481d70b..eb746cf0ae35 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1150,8 +1150,8 @@ in
       "sha256-GalcfOuvS5DdWo0/zIiyUD4T52tDoqml3chHv5KePrk=";
 
   mypy-boto3-route53resolver =
-    buildMypyBoto3Package "route53resolver" "1.45.0"
-      "sha256-/SHQRrqIehRp3x8ypI/GLTSnY6t7FG9G4lzZiYy04eU=";
+    buildMypyBoto3Package "route53resolver" "1.45.6"
+      "sha256-P14+7hJrXYt/kvViKHwk+24JZ2/zx/BMOOlf4ggV6EA=";
 
   mypy-boto3-rum =
     buildMypyBoto3Package "rum" "1.45.0"
