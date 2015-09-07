From: "Rommel M. Martinez" <ebzzry@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cabal2nix: fixed typo in version.
Date: Mon, 07 Sep 2015 22:04:13 +0000
Message-ID: <9709.patch.35308aa6a318@nixpkgs.nixlore.dev>
In-Reply-To: <9709@nixpkgs.nixlore.dev>
References: <9709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9709/commits/35308aa6a318f35f3fa07b5f418ee537d6d82ee2
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/haskell/cabal2nix/cabal2nix.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/haskell/cabal2nix/cabal2nix.nix b/pkgs/development/tools/haskell/cabal2nix/cabal2nix.nix
index ad612fd4422d..64ca261b1a71 100644
--- a/pkgs/development/tools/haskell/cabal2nix/cabal2nix.nix
+++ b/pkgs/development/tools/haskell/cabal2nix/cabal2nix.nix
@@ -5,7 +5,7 @@
 
 mkDerivation rec {
   pname = "cabal2nix";
-  version = "20180903";
+  version = "20150903";
   src = fetchFromGitHub {
     owner = "nixos";
     repo = "cabal2nix";
