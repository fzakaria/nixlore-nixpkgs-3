From: "Erlend Hamberg" <erlend@hamberg.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] erlangR21: 21.2.3 -> 21.3.7.1
Date: Thu, 06 Jun 2019 11:08:09 +0000
Message-ID: <62768.patch.0b37cf8db644@nixpkgs.nixlore.dev>
In-Reply-To: <62768@nixpkgs.nixlore.dev>
References: <62768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62768/commits/0b37cf8db644831bac4450e51bc654153479de68
X-GitHub-Login: ehamberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/erlang/R21.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/R21.nix b/pkgs/development/interpreters/erlang/R21.nix
index 28166dfc0b0a..8c4e1561ec0a 100644
--- a/pkgs/development/interpreters/erlang/R21.nix
+++ b/pkgs/development/interpreters/erlang/R21.nix
@@ -1,8 +1,8 @@
 { mkDerivation }:
 
 mkDerivation rec {
-  version = "21.2.3";
-  sha256 = "1v47c7bddbp31y6f8yzdjyvgcx9sskxql33k7cs0p5fmr05hhxws";
+  version = "21.3.7.1";
+  sha256 = "03vbp22vwra3zz76q3sjv23lmic60gi96a7dncry8whbfp4i4j8a";
 
   prePatch = ''
     substituteInPlace configure.in --replace '`sw_vers -productVersion`' '10.10'
