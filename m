From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] neovim: update for latest nightly
Date: Sat, 23 May 2015 18:17:30 +0000
Message-ID: <7956.patch.57b84ad7e43d@nixpkgs.nixlore.dev>
In-Reply-To: <7956@nixpkgs.nixlore.dev>
References: <7956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7956/commits/57b84ad7e43ddd21163ff8bd3556bfe3ad091190
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
index 76f918610dbe..477f9bc85694 100644
--- a/pkgs/applications/editors/neovim/default.nix
+++ b/pkgs/applications/editors/neovim/default.nix
@@ -9,8 +9,8 @@ stdenv.mkDerivation rec {
 
   src = fetchgit {
     url = "https://github.com/neovim/neovim";
-    rev = "8c27b0dd45731b1eb70edeafd9729b4d25b07f87";
-    sha256 = "5df4ed304451cab35619c5b8c55fe165997f2a3f4aacb68706f77222daa8cd18";
+    rev = "8ef5a61dd6bcaa24d26e450041bcba821fa3dbc7";
+    sha256 = "3bc707febe8bedc430b79a9c3d3717abc93d85ded33bcc32268e4f49f75635ff";
   };
 
   libmsgpack = stdenv.mkDerivation rec {
