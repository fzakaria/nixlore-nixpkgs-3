From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] Update pkgs/development/libraries/opencascade-occt/default.nix
Date: Mon, 11 Feb 2019 12:03:34 +0000
Message-ID: <55561.patch.1c2a8bbe85d2@nixpkgs.nixlore.dev>
In-Reply-To: <55561@nixpkgs.nixlore.dev>
References: <55561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55561/commits/1c2a8bbe85d263728f43cc7b5869b89ea7958ec5
X-GitHub-Login: amiloradovsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: amiloradovsky <miloradovsky@gmail.com>
---
 pkgs/development/libraries/opencascade-occt/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/opencascade-occt/default.nix b/pkgs/development/libraries/opencascade-occt/default.nix
index 7c2f3413ac86..18c03d949cf0 100644
--- a/pkgs/development/libraries/opencascade-occt/default.nix
+++ b/pkgs/development/libraries/opencascade-occt/default.nix
@@ -12,7 +12,6 @@
 }:
 
 let version = "7.3.0p2";
-    patch = "p2";
     commit = "V7_3_0p2";
 
 in stdenv.mkDerivation {
