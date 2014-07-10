From: "William Roe" <willroe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Remove full stop from description
Date: Thu, 10 Jul 2014 14:05:27 +0000
Message-ID: <3233.patch.8788eb09c7cf@nixpkgs.nixlore.dev>
In-Reply-To: <3233@nixpkgs.nixlore.dev>
References: <3233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3233/commits/8788eb09c7cf1797a6f7e9900d7a962a752066bd
X-GitHub-Login: wjlroe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/exercism/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/exercism/default.nix b/pkgs/development/tools/exercism/default.nix
index 56434ec38d99..6c9093825227 100644
--- a/pkgs/development/tools/exercism/default.nix
+++ b/pkgs/development/tools/exercism/default.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = {
-    description = "A Go based command line tool for exercism.io.";
+    description = "A Go based command line tool for exercism.io";
     homepage    = http://exercism.io;
     license     = stdenv.lib.licenses.mit;
     platforms   = stdenv.lib.platforms.unix;
