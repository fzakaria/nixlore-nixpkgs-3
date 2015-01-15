From: "koral" <koral@mailoo.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] either: 4.3.2 -> 4.3.2.1
Date: Thu, 15 Jan 2015 20:12:39 +0000
Message-ID: <5790.patch.90658e62a4bc@nixpkgs.nixlore.dev>
In-Reply-To: <5790@nixpkgs.nixlore.dev>
References: <5790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5790/commits/90658e62a4bc3fe071acb64d921c93f3a44543b7
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/haskell/either/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/haskell/either/default.nix b/pkgs/development/libraries/haskell/either/default.nix
index f7e7cead1ac3..70c8573ade5b 100644
--- a/pkgs/development/libraries/haskell/either/default.nix
+++ b/pkgs/development/libraries/haskell/either/default.nix
@@ -7,8 +7,8 @@
 
 cabal.mkDerivation (self: {
   pname = "either";
-  version = "4.3.2";
-  sha256 = "0bmw4qc263fs5ivf94qfzrq26v8kflb13gims7c474d4jhg8g0w1";
+  version = "4.3.2.1";
+  sha256 = "09c1xal7d6azw0cc8mwi0ry8blysg29cmyfipdhg1b7vzyjavv22";
   buildDepends = [
     bifunctors exceptions free monadControl MonadRandom mtl profunctors
     semigroupoids semigroups transformers transformersBase
