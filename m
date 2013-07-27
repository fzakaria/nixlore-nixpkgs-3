From: "Alexander Foremny" <alexanderforemny@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add jailbreak to Elm server
Date: Sat, 27 Jul 2013 08:30:06 +0000
Message-ID: <782.patch.828b1de8f48b@nixpkgs.nixlore.dev>
In-Reply-To: <782@nixpkgs.nixlore.dev>
References: <782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/782/commits/828b1de8f48b1bc9371c2bf787e0d333ccbee922
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/elm/elm-server.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/elm/elm-server.nix b/pkgs/development/compilers/elm/elm-server.nix
index 1750213ac8af..bce0e933732f 100644
--- a/pkgs/development/compilers/elm/elm-server.nix
+++ b/pkgs/development/compilers/elm/elm-server.nix
@@ -3,6 +3,7 @@
 }:
 
 cabal.mkDerivation (self: {
+  jailbreak = true;
   pname = "elm-server";
   version = "0.8";
   sha256 = "0mnxayfg54f5mr27sd1zw3xrdijppgvrz2yzzmhp07qc1jiyfald";
