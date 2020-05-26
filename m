From: "Ben Sima" <ben@bsima.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] shen-sources: set platforms to all
Date: Tue, 26 May 2020 04:32:44 +0000
Message-ID: <88915.patch.976d2e5c0d3a@nixpkgs.nixlore.dev>
In-Reply-To: <88915@nixpkgs.nixlore.dev>
References: <88915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88915/commits/976d2e5c0d3afd23c0a7c1c7a98253fdf912719f
X-GitHub-Login: bsima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/88915#issuecomment-636138041
---
 pkgs/development/interpreters/shen-sources/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/shen-sources/default.nix b/pkgs/development/interpreters/shen-sources/default.nix
index 42376689f545..f35631daa282 100644
--- a/pkgs/development/interpreters/shen-sources/default.nix
+++ b/pkgs/development/interpreters/shen-sources/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
   meta = with stdenv.lib; {
     homepage = https://shenlanguage.org;
     description = "Source code for the Shen Language";
-    platforms = platforms.linux;
+    platforms = platforms.all;
     maintainers = with maintainers; [ bsima ];
     license = licenses.bsd3;
   };
