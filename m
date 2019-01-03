From: "siraben" <bensiraphob@hotmail.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Update version of Powder Toy.
Date: Thu, 03 Jan 2019 13:00:37 +0000
Message-ID: <53311.patch.3f24867c0936@nixpkgs.nixlore.dev>
In-Reply-To: <53311@nixpkgs.nixlore.dev>
References: <53311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53311/commits/3f24867c0936843273ba4a559c39eb1bd0fbed1e
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/the-powder-toy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/the-powder-toy/default.nix b/pkgs/games/the-powder-toy/default.nix
index 6d10b8e2072f..d49d4392c4f1 100644
--- a/pkgs/games/the-powder-toy/default.nix
+++ b/pkgs/games/the-powder-toy/default.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation rec {
   name = "the-powder-toy-${version}";
-  version = "92.5";
+  version = "93.3";
 
   src = fetchFromGitHub {
     owner = "simtr";
