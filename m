From: "Bignaux Ronan" <ronan@aimao.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] z88dk: init at unstable-2018-02-20
Date: Fri, 16 Feb 2018 14:07:54 +0000
Message-ID: <35039.patch.a0251555c49c@nixpkgs.nixlore.dev>
In-Reply-To: <35039@nixpkgs.nixlore.dev>
References: <35039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35039/commits/a0251555c49c8e4f3a718ff9dfc0da15be4ffbec
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/z88dk/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/z88dk/default.nix b/pkgs/development/compilers/z88dk/default.nix
index df6e5653944d..47fb2f3a32da 100644
--- a/pkgs/development/compilers/z88dk/default.nix
+++ b/pkgs/development/compilers/z88dk/default.nix
@@ -3,15 +3,15 @@
 stdenv.mkDerivation rec {
 
   repo = "z88dk";
-  version = "unstable-2018-02-17";
-  rev = "49a7c6032b2675af742f5b0b3aa5bd5260bdd814";
+  version = "unstable-2018-02-20";
+  rev = "da4648333983e4b6755a343ba917a7e4af23de7c";
   short_rev = "${builtins.substring 0 7 rev}";
   name = "${repo}-${version}";
 
   src = fetchFromGitHub {
     inherit rev repo;
     owner = "z88dk";
-    sha256 = "0jd312jcl0rqn15c2nbllpqz2x67hwvkhlz2smbqjyv8mrbhqbcc";
+    sha256 = "1iq9m9sjbsmwb39fdzii8lwjk3d8zq92jhh8dd7nmcdggqg81sy9";
   };
 
   meta = with stdenv.lib; {
