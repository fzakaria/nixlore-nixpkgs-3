From: "Emil Rangden" <emil.rangden@chas.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jailbreak http-attoparsec list-tries and socket-io
Date: Tue, 12 Aug 2014 13:12:29 +0000
Message-ID: <3551.patch.b90b4d81f2fb@nixpkgs.nixlore.dev>
In-Reply-To: <3551@nixpkgs.nixlore.dev>
References: <3551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3551/commits/b90b4d81f2fb16ff44c20733e17fd4ab77c4f7f4
X-GitHub-Login: monocell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/haskell/http-attoparsec/default.nix | 1 +
 pkgs/development/libraries/haskell/list-tries/default.nix      | 1 +
 pkgs/development/libraries/haskell/socket-io/default.nix       | 1 +
 3 files changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/haskell/http-attoparsec/default.nix b/pkgs/development/libraries/haskell/http-attoparsec/default.nix
index 56043e385c53..4df592eb3819 100644
--- a/pkgs/development/libraries/haskell/http-attoparsec/default.nix
+++ b/pkgs/development/libraries/haskell/http-attoparsec/default.nix
@@ -6,6 +6,7 @@ cabal.mkDerivation (self: {
   pname = "http-attoparsec";
   version = "0.1.1";
   sha256 = "12l892fix11mrvm10awwvv31y59q5rb6gb0sqjp6l4p4ym9ngqa3";
+  jailbreak = true;
   buildDepends = [ attoparsec httpTypes ];
   meta = {
     homepage = "https://github.com/tlaitinen/http-attoparsec";
diff --git a/pkgs/development/libraries/haskell/list-tries/default.nix b/pkgs/development/libraries/haskell/list-tries/default.nix
index 3f332dd4083e..fab1347c705f 100644
--- a/pkgs/development/libraries/haskell/list-tries/default.nix
+++ b/pkgs/development/libraries/haskell/list-tries/default.nix
@@ -6,6 +6,7 @@ cabal.mkDerivation (self: {
   pname = "list-tries";
   version = "0.5.2";
   sha256 = "0lfl35i1k3nnv8q6bhwq4sr197fylin2hmxa4b96kfcc22xfzwy6";
+  jailbreak = true;
   isLibrary = true;
   isExecutable = true;
   buildDepends = [ binary dlist ];
diff --git a/pkgs/development/libraries/haskell/socket-io/default.nix b/pkgs/development/libraries/haskell/socket-io/default.nix
index 028bc829926a..366a18b52a84 100644
--- a/pkgs/development/libraries/haskell/socket-io/default.nix
+++ b/pkgs/development/libraries/haskell/socket-io/default.nix
@@ -8,6 +8,7 @@ cabal.mkDerivation (self: {
   pname = "socket-io";
   version = "1.0.1";
   sha256 = "0257c5wf6b9rmprqq5q5d7fih4s2szwv98w16ggl61p8khf5d2qs";
+  jailbreak = true;
   buildDepends = [
     aeson attoparsec engineIo mtl stm text transformers
     unorderedContainers vector
