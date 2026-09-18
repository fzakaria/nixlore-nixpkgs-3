From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scipopt-scip: 10.0.3 -> 10.1.1
Date: Fri, 18 Sep 2026 14:23:07 +0000
Message-ID: <564609.patch.0d5a9cd7cad4@nixpkgs.nixlore.dev>
In-Reply-To: <564609@nixpkgs.nixlore.dev>
References: <564609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564609/commits/0d5a9cd7cad47d494cb1658183329d36641f4080
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scipopt-scip/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/scipopt-scip/package.nix b/pkgs/by-name/sc/scipopt-scip/package.nix
index 01c7858ffa87..664d2b684bee 100644
--- a/pkgs/by-name/sc/scipopt-scip/package.nix
+++ b/pkgs/by-name/sc/scipopt-scip/package.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "scipopt-scip";
-  version = "10.0.3";
+  version = "10.1.1";
 
   src = fetchFromGitHub {
     owner = "scipopt";
     repo = "scip";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dR2H18xLbLko3AQMiEwAL5mzLYcUD9U9g3AjWDT5Kz8=";
+    hash = "sha256-G3wKqaBd7uTcyU6auanSmBoWA1uRXgVR3j/QXHQbadw=";
   };
 
   nativeBuildInputs = [ cmake ];
