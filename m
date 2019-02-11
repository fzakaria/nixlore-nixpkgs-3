From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] Update pkgs/development/libraries/opencascade-occt/default.nix
Date: Mon, 11 Feb 2019 12:03:33 +0000
Message-ID: <55561.patch.8e8949b57b04@nixpkgs.nixlore.dev>
In-Reply-To: <55561@nixpkgs.nixlore.dev>
References: <55561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55561/commits/8e8949b57b04c0d98967564916f4eae1a584ce48
X-GitHub-Login: amiloradovsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: amiloradovsky <miloradovsky@gmail.com>
---
 pkgs/development/libraries/opencascade-occt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/opencascade-occt/default.nix b/pkgs/development/libraries/opencascade-occt/default.nix
index 52c40d6b8322..7c2f3413ac86 100644
--- a/pkgs/development/libraries/opencascade-occt/default.nix
+++ b/pkgs/development/libraries/opencascade-occt/default.nix
@@ -11,7 +11,7 @@
 , doxygen
 }:
 
-let version = "7.3.0";
+let version = "7.3.0p2";
     patch = "p2";
     commit = "V7_3_0p2";
 
