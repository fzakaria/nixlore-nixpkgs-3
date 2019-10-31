From: "Lars Gregori" <github@larsgregori.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] Update pkgs/development/compilers/sapmachine/default.nix
Date: Thu, 31 Oct 2019 20:29:32 +0000
Message-ID: <72385.patch.8b2564bc1359@nixpkgs.nixlore.dev>
In-Reply-To: <72385@nixpkgs.nixlore.dev>
References: <72385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72385/commits/8b2564bc13597b6f68f56c3c5ee958cae60d9722
X-GitHub-Login: choas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Lassulus <github@lassul.us>
---
 pkgs/development/compilers/sapmachine/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/compilers/sapmachine/default.nix b/pkgs/development/compilers/sapmachine/default.nix
index 82d526b85200..b4781e1bb7f9 100644
--- a/pkgs/development/compilers/sapmachine/default.nix
+++ b/pkgs/development/compilers/sapmachine/default.nix
@@ -52,4 +52,3 @@ in stdenv.mkDerivation rec {
     platforms = [ "x86_64-linux" "x86_64-darwin" ];
   };
 }
-in jdk
