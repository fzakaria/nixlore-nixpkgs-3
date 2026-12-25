From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mltonHEAD: 61baac7 -> 725dfdd
Date: Fri, 25 Dec 2026 21:41:54 +0000
Message-ID: <607408.patch.648d73f3feab@nixpkgs.nixlore.dev>
In-Reply-To: <607408@nixpkgs.nixlore.dev>
References: <607408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607408/commits/648d73f3feab7037b497ce736d6698638b4a3650
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/mlton/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/mlton/default.nix b/pkgs/development/compilers/mlton/default.nix
index 89e4ee50a531..6cf1448ee53a 100644
--- a/pkgs/development/compilers/mlton/default.nix
+++ b/pkgs/development/compilers/mlton/default.nix
@@ -35,9 +35,7 @@ rec {
   mltonHEAD = callPackage ./from-git-source.nix {
     mltonBootstrap = mlton20241230Binary;
     version = "HEAD";
-    rev = "61baac7108fbd91413f0537b7a42d9a1023455f4";
-    hash = "sha256-nWR7ZaXfKxeXfZ9IHipAQ39ASVtva4BeDHP3Zq8mqPo=";
-    # https://github.com/MLton/mlton/issues/631
-    doCheck = !stdenv.hostPlatform.isDarwin;
+    rev = "725dfdd9d0f9d7a93216394200198339ecfcb886";
+    hash = "sha256-PDGWQT9rRLk3uFhibo+l8tbXYvC+USduNjntm2dU/qs=";
   };
 }
