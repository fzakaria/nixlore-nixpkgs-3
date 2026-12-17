From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] urdfdom: 6.0.0 -> 6.0.2
Date: Thu, 17 Dec 2026 21:22:32 +0000
Message-ID: <603937.patch.3b6c3e1991bd@nixpkgs.nixlore.dev>
In-Reply-To: <603937@nixpkgs.nixlore.dev>
References: <603937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603937/commits/3b6c3e1991bd6b04f03bc2754014db58b8efde3c
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ros/urdfdom/compare/6.0.0...6.0.2
---
 pkgs/by-name/ur/urdfdom/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ur/urdfdom/package.nix b/pkgs/by-name/ur/urdfdom/package.nix
index 6a690ecfce04..5952e88d7efc 100644
--- a/pkgs/by-name/ur/urdfdom/package.nix
+++ b/pkgs/by-name/ur/urdfdom/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "urdfdom";
-  version = "6.0.0";
+  version = "6.0.2";
 
   src = fetchFromGitHub {
     owner = "ros";
     repo = "urdfdom";
     tag = finalAttrs.version;
-    hash = "sha256-7ExQaz1/QshWwX8C3F2ZY4/Ty8U3/dXnBfwjGYB0SRg=";
+    hash = "sha256-PZfH2nCejyXqArrNNF69R2h6rSC4XlDFyjysQrbLcZo=";
   };
 
   patches = [
