From: "uku" <hi@uku.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tauon: set pname to tauon-music-box
Date: Fri, 25 Dec 2026 17:01:50 +0000
Message-ID: <607298.patch.8d8f65e7fa14@nixpkgs.nixlore.dev>
In-Reply-To: <607298@nixpkgs.nixlore.dev>
References: <607298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607298/commits/8d8f65e7fa1463be6ae576b99a01de548ddc2149
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes a build failure in pythonMetadataCheckHook
---
 pkgs/by-name/ta/tauon/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/tauon/package.nix b/pkgs/by-name/ta/tauon/package.nix
index c21f238c3416..ba2b357a3362 100644
--- a/pkgs/by-name/ta/tauon/package.nix
+++ b/pkgs/by-name/ta/tauon/package.nix
@@ -59,7 +59,7 @@ let
   };
 in
 python3Packages.buildPythonApplication {
-  pname = "tauon";
+  pname = "tauon-music-box";
   pyproject = true;
   inherit version src;
 
