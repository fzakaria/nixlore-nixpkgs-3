From: "tomberek" <tomberek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jailbreak haste-perch for base==4.6 req
Date: Fri, 04 Jul 2014 16:17:22 +0000
Message-ID: <3178.patch.ce5c883ecfad@nixpkgs.nixlore.dev>
In-Reply-To: <3178@nixpkgs.nixlore.dev>
References: <3178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3178/commits/ce5c883ecfad7b837c16c6da0c48902371c17fea
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/haskell/haste-perch/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/haskell/haste-perch/default.nix b/pkgs/development/libraries/haskell/haste-perch/default.nix
index e9e1dfb6a259..3fb7f0499c03 100644
--- a/pkgs/development/libraries/haskell/haste-perch/default.nix
+++ b/pkgs/development/libraries/haskell/haste-perch/default.nix
@@ -5,6 +5,7 @@ cabal.mkDerivation (self: {
   version = "0.1.0.0";
   sha256 = "0g2ijb0mzqs2iq4i47biaxbsg4v15w9ky6yyz6wmngwf06rg4iwj";
   buildDepends = [ hasteCompiler mtl ];
+  jailbreak = true;
   meta = {
     homepage = "https://github.com/agocorona/haste-perch";
     description = "Create dynamic HTML in the browser using blaze-html-style notation with Haste";
