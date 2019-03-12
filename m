From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] tamsyn: refactor
Date: Tue, 12 Mar 2019 03:36:10 +0000
Message-ID: <57482.patch.519515da662e@nixpkgs.nixlore.dev>
In-Reply-To: <57482@nixpkgs.nixlore.dev>
References: <57482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57482/commits/519515da662ed099142de97ecd1d94f52a4ccc74
X-GitHub-Login: robertseaton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: robertseaton <robbpseaton@gmail.com>
---
 pkgs/data/fonts/tamsyn/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/tamsyn/default.nix b/pkgs/data/fonts/tamsyn/default.nix
index 58b78e82cbeb..c538151fb4ac 100644
--- a/pkgs/data/fonts/tamsyn/default.nix
+++ b/pkgs/data/fonts/tamsyn/default.nix
@@ -2,7 +2,7 @@
 
 let
   version = "1.11"; 
-in stdenv.mkDerivation rec {
+in stdenv.mkDerivation {
   name = "tamsyn-font-${version}";
 
   src = fetchurl {
