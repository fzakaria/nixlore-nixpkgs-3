From: "Justin Wood" <justin.k.wood@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ErlangR21: 21.3.7.1 -> 21.3.8.3
Date: Mon, 10 Jun 2019 14:55:25 +0000
Message-ID: <62952.patch.091381eb8b30@nixpkgs.nixlore.dev>
In-Reply-To: <62952@nixpkgs.nixlore.dev>
References: <62952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62952/commits/091381eb8b30ca8d3b0c71c36469060fe53485bb
X-GitHub-Login: ankhers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/erlang/R21.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/R21.nix b/pkgs/development/interpreters/erlang/R21.nix
index 8c4e1561ec0a..60eb6c8a6a5e 100644
--- a/pkgs/development/interpreters/erlang/R21.nix
+++ b/pkgs/development/interpreters/erlang/R21.nix
@@ -1,8 +1,8 @@
 { mkDerivation }:
 
 mkDerivation rec {
-  version = "21.3.7.1";
-  sha256 = "03vbp22vwra3zz76q3sjv23lmic60gi96a7dncry8whbfp4i4j8a";
+  version = "21.3.8.3";
+  sha256 = "1szybirrcpqsl2nmlmpbkxjqnm6i7l7bma87m5cpwi0kpvlxwmcw";
 
   prePatch = ''
     substituteInPlace configure.in --replace '`sw_vers -productVersion`' '10.10'
