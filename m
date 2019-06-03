From: "Justin Wood" <justin.k.wood@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] erlangR21: 21.2.3 -> 21.3.8.2
Date: Mon, 03 Jun 2019 17:48:15 +0000
Message-ID: <62625.patch.975c4bda80b4@nixpkgs.nixlore.dev>
In-Reply-To: <62625@nixpkgs.nixlore.dev>
References: <62625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62625/commits/975c4bda80b43560d34605c0a12bb09add02b414
X-GitHub-Login: ankhers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/erlang/R21.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/R21.nix b/pkgs/development/interpreters/erlang/R21.nix
index 28166dfc0b0a..7857d6d07c29 100644
--- a/pkgs/development/interpreters/erlang/R21.nix
+++ b/pkgs/development/interpreters/erlang/R21.nix
@@ -1,8 +1,8 @@
 { mkDerivation }:
 
 mkDerivation rec {
-  version = "21.2.3";
-  sha256 = "1v47c7bddbp31y6f8yzdjyvgcx9sskxql33k7cs0p5fmr05hhxws";
+  version = "21.3.8.2";
+  sha256 = "1jpqvgi4m1mk9xk7m6264dp5b8hk4xipx4jg8vj7bhm0dxvq3mir";
 
   prePatch = ''
     substituteInPlace configure.in --replace '`sw_vers -productVersion`' '10.10'
