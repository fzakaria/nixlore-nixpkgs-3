From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/19] haskell-list-t: version bump
Date: Sat, 07 Feb 2015 19:30:07 +0000
Message-ID: <6220.patch.51606074cd20@nixpkgs.nixlore.dev>
In-Reply-To: <6220@nixpkgs.nixlore.dev>
References: <6220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6220/commits/51606074cd20f413966d699a2e49f7a45c4f0359
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/haskell/list-t/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/haskell/list-t/default.nix b/pkgs/development/libraries/haskell/list-t/default.nix
index 9df455650f5d..442ffc2028ac 100644
--- a/pkgs/development/libraries/haskell/list-t/default.nix
+++ b/pkgs/development/libraries/haskell/list-t/default.nix
@@ -6,12 +6,12 @@
 
 cabal.mkDerivation (self: {
   pname = "list-t";
-  version = "0.3.0";
-  sha256 = "091gz47gisajd2p0iwx0mw99bivfl7wpyddg1ypsvjv2qax94cm9";
+  version = "0.4.2";
+  sha256 = "0n6zc7n5znjas9mgh3a9bn44xv55910i6c3b2l83n4pl9fnad03v";
   buildDepends = [
     basePrelude mmorph monadControl transformers transformersBase
   ];
-  testDepends = [ basePrelude HTF mtlPrelude ];
+  testDepends = [ basePrelude HTF mmorph mtlPrelude ];
   meta = {
     homepage = "https://github.com/nikita-volkov/list-t";
     description = "ListT done right";
