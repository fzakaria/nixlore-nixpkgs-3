From: "rnhmjoj" <micheleguerinirocco@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rewritefs: 2016-02-08 -> 2016-07-27
Date: Wed, 27 Jul 2016 03:40:01 +0000
Message-ID: <17290.patch.50cbb5bd30a0@nixpkgs.nixlore.dev>
In-Reply-To: <17290@nixpkgs.nixlore.dev>
References: <17290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17290/commits/50cbb5bd30a09d5f8a6069384c05be57b2601a0d
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/rewritefs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/rewritefs/default.nix b/pkgs/os-specific/linux/rewritefs/default.nix
index e0f39a558a08..362f3edbc92a 100644
--- a/pkgs/os-specific/linux/rewritefs/default.nix
+++ b/pkgs/os-specific/linux/rewritefs/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   name = "rewritefs-${version}";
-  version = "2016-02-08";
+  version = "2016-07-27";
 
   src = fetchFromGitHub {
     owner = "sloonz";
     repo = "rewritefs";
-    rev = "3ac0d1789bb9d48dbeddc6721d00eef19d1dc956";
-    sha256 = "0bj8mq5hd52afmy01dyhqsx2rby7injhg96x9z3gyv0r90wa59bh";
+    rev = "fe19d389746bdffcc1cc7b3e3156dbacd04b4e9b";
+    sha256 = "15bcxprkxf0xqxljsqhb0jpi7p1vwqcb00sjs7nzrj7vh2p7mqla";
   };
  
   buildInputs = [ pkgconfig fuse pcre ];
