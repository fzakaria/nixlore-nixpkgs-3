From: "Philip Dexter" <philip.dexter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] regex-applicative: update to 0.3.1
Date: Tue, 03 Mar 2015 17:10:43 +0000
Message-ID: <6647.patch.0175eae1a618@nixpkgs.nixlore.dev>
In-Reply-To: <6647@nixpkgs.nixlore.dev>
References: <6647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6647/commits/0175eae1a618fdd4b8ded6a4c72f3cfa8d5041c8
X-GitHub-Login: philipdexter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/haskell/regex-applicative/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/haskell/regex-applicative/default.nix b/pkgs/development/libraries/haskell/regex-applicative/default.nix
index 1e3b5b96346c..b8505d2ee453 100644
--- a/pkgs/development/libraries/haskell/regex-applicative/default.nix
+++ b/pkgs/development/libraries/haskell/regex-applicative/default.nix
@@ -6,8 +6,8 @@
 
 cabal.mkDerivation (self: {
   pname = "regex-applicative";
-  version = "0.3.0.3";
-  sha256 = "111j6x1j7bx5viz2hmgyvcdwfrv5x3f9mifx888hyd3hz850wpwc";
+  version = "0.3.1";
+  sha256 = "1klmi101zfpngf8c7fp2ch48kadbw6xs5lg0h00x7wi0zfrdbf0y";
   buildDepends = [ transformers ];
   testDepends = [
     smallcheck tasty tastyHunit tastySmallcheck transformers
