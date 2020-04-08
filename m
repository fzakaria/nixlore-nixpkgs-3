From: "Jesse Wattenbarger" <jesse.j.wattenbarger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/development/compilers/dasm/default.nix
Date: Wed, 08 Apr 2020 17:12:46 +0000
Message-ID: <84739.patch.43b23b59bb20@nixpkgs.nixlore.dev>
In-Reply-To: <84739@nixpkgs.nixlore.dev>
References: <84739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84739/commits/43b23b59bb207e3cb3f481400c6ea6bcff9c5446
X-GitHub-Login: jjwatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Daniel Schaefer <git@danielschaefer.me>
---
 pkgs/development/compilers/dasm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/dasm/default.nix b/pkgs/development/compilers/dasm/default.nix
index 2cc33bc242c9..61b9f466c285 100644
--- a/pkgs/development/compilers/dasm/default.nix
+++ b/pkgs/development/compilers/dasm/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
 	'';
 
 	preCheck = ''
-		patchShebangs ./tests/
+		patchShebangs ./test/
 	'';
 
 	checkTarget = "test";
