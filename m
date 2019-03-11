From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Update pkgs/development/tools/misc/findnewest/default.nix
Date: Mon, 11 Mar 2019 19:39:56 +0000
Message-ID: <57435.patch.8556aded362f@nixpkgs.nixlore.dev>
In-Reply-To: <57435@nixpkgs.nixlore.dev>
References: <57435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57435/commits/8556aded362fcd9b86c29fe636e6a0bf53f78ba3
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: bhipple <bhipple@protonmail.com>
---
 pkgs/development/tools/misc/findnewest/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/findnewest/default.nix b/pkgs/development/tools/misc/findnewest/default.nix
index a84b77473bf8..535cfb6960f0 100644
--- a/pkgs/development/tools/misc/findnewest/default.nix
+++ b/pkgs/development/tools/misc/findnewest/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchFromGitHub, autoreconfHook }:
 
 stdenv.mkDerivation rec {
-  name = "findnewest-${version}";
+  pname = "findnewest";
   version = "0.3";
 
   src = fetchFromGitHub {
