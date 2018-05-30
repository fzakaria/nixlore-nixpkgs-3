From: "Francois-Rene Rideau" <fare@tunes.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gambit-unstable: 2018-03-26 -> 2018-05-30
Date: Wed, 30 May 2018 12:45:58 +0000
Message-ID: <41253.patch.69926e61ea38@nixpkgs.nixlore.dev>
In-Reply-To: <41253@nixpkgs.nixlore.dev>
References: <41253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41253/commits/69926e61ea3870832bcc4183656803b21e7703d8
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gambit/unstable.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/gambit/unstable.nix b/pkgs/development/compilers/gambit/unstable.nix
index f98fd5ca935a..545bece12c48 100644
--- a/pkgs/development/compilers/gambit/unstable.nix
+++ b/pkgs/development/compilers/gambit/unstable.nix
@@ -1,11 +1,11 @@
 { callPackage, fetchgit }:
 
 callPackage ./build.nix {
-  version = "unstable-2018-03-26";
-  git-version = "4.8.9-8-g793679bd";
+  version = "unstable-2018-05-30";
+  git-version = "4.8.9-54-gffe8841b";
   SRC = fetchgit {
     url = "https://github.com/feeley/gambit.git";
-    rev = "793679bd57eb6275cb06e6570b05f4a78df61bf9";
-    sha256 = "0bippvmrc8vcaa6ka3mhzfgkagb6a1616g7nxk0i0wapxai5cngj";
+    rev = "ffe8841b56330eb86fd794b16dc7f83914ecc7c5";
+    sha256 = "1xzkwa2f6zazybbgd5zynhr36krayhr29vsbras5ld63hkrxrp7q";
   };
 }
