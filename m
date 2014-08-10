From: "Mateusz Kowalczyk" <fuuzetsu@fuuzetsu.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/51] haskell-twitter-conduit: update to 0.0.5.5
Date: Sun, 10 Aug 2014 01:43:38 +0000
Message-ID: <3511.patch.077f841ec5bf@nixpkgs.nixlore.dev>
In-Reply-To: <3511@nixpkgs.nixlore.dev>
References: <3511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3511/commits/077f841ec5bf9705595d33fbcd6f13c9ea419738
X-GitHub-Login: meisternu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes a build failure too.
---
 .../development/libraries/haskell/twitter-conduit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/haskell/twitter-conduit/default.nix b/pkgs/development/libraries/haskell/twitter-conduit/default.nix
index f5b086430fd1..bf2652fa792e 100644
--- a/pkgs/development/libraries/haskell/twitter-conduit/default.nix
+++ b/pkgs/development/libraries/haskell/twitter-conduit/default.nix
@@ -9,8 +9,8 @@
 
 cabal.mkDerivation (self: {
   pname = "twitter-conduit";
-  version = "0.0.5.4";
-  sha256 = "1dpblbf05yv3p03mxawvljm7kba0fk7nn6vviafqbb9lg2f1zpw3";
+  version = "0.0.5.5";
+  sha256 = "13wk863xjlg8g62yhbq4aar7z77n0awh500l6v41fam99lihzxab";
   isLibrary = true;
   isExecutable = true;
   buildDepends = [
