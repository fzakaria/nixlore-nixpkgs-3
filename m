From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] Update pkgs/top-level/all-packages.nix
Date: Mon, 11 Feb 2019 12:03:31 +0000
Message-ID: <55561.patch.ba32006921ef@nixpkgs.nixlore.dev>
In-Reply-To: <55561@nixpkgs.nixlore.dev>
References: <55561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55561/commits/ba32006921ef6439b38f5ca1b273ed6f94ab37f4
X-GitHub-Login: amiloradovsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: amiloradovsky <miloradovsky@gmail.com>
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c41e24ddf827..2f403a05a7cd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11832,7 +11832,7 @@ in
   openbabel = callPackage ../development/libraries/openbabel { };
 
   opencascade = callPackage ../development/libraries/opencascade { };
-  opencascade_occt = callPackage ../development/libraries/opencascade-occt { };
+  opencascade-occt = callPackage ../development/libraries/opencascade-occt { };
 
   opencl-headersGen = v: callPackage ../development/libraries/opencl-headers { version = v; };
   opencl-headers_1_2 = opencl-headersGen "12";
