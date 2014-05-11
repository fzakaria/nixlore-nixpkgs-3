From: "Linquize" <linquize@yahoo.com.hk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pandoc-citeproc: Update to 0.3.1
Date: Sun, 11 May 2014 19:07:50 +0000
Message-ID: <2616.patch.0ca3b9a549f0@nixpkgs.nixlore.dev>
In-Reply-To: <2616@nixpkgs.nixlore.dev>
References: <2616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2616/commits/0ca3b9a549f05ef18e28138a74dc375c735e9e00
X-GitHub-Login: linquize
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/haskell/pandoc-citeproc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/haskell/pandoc-citeproc/default.nix b/pkgs/development/libraries/haskell/pandoc-citeproc/default.nix
index 62044cc9f5f6..9738ad9e19ca 100644
--- a/pkgs/development/libraries/haskell/pandoc-citeproc/default.nix
+++ b/pkgs/development/libraries/haskell/pandoc-citeproc/default.nix
@@ -6,8 +6,8 @@
 
 cabal.mkDerivation (self: {
   pname = "pandoc-citeproc";
-  version = "0.3.0.1";
-  sha256 = "1w8ljf0mc5a3bqv0hymg2daafkrlzdzar23l4yqakjr21n75nvlx";
+  version = "0.3.1";
+  sha256 = "06ck5qfajzwdsmcqvkcs85andxxrifvsfsybf14m7jd6r8y4bg26";
   isLibrary = true;
   isExecutable = true;
   buildDepends = [
