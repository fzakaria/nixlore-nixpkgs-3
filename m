From: "bhougland18" <benjamin.hougland@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] Update pkgs/tools/misc/babashka/default.nix
Date: Mon, 30 Mar 2020 13:33:31 +0000
Message-ID: <83776.patch.8d96da83da3c@nixpkgs.nixlore.dev>
In-Reply-To: <83776@nixpkgs.nixlore.dev>
References: <83776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83776/commits/8d96da83da3cf80c5c4e1d70d690e34843cd830b
X-GitHub-Login: bhougland18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Anderson Torres <torres.anderson.85@protonmail.com>
---
 pkgs/tools/misc/babashka/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/babashka/default.nix b/pkgs/tools/misc/babashka/default.nix
index c78313bd7fe8..9f93bcf6f2d1 100644
--- a/pkgs/tools/misc/babashka/default.nix
+++ b/pkgs/tools/misc/babashka/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, lib, graalvm8 }:
-
+with stdenv.lib;
 stdenv.mkDerivation rec{
   pname = "babashka";
   version = "0.0.78";
