From: "Stewart Mackenzie" <setori88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hammer: version bump
Date: Sat, 27 Dec 2014 13:37:49 +0000
Message-ID: <5481.patch.247cc8b9ef1e@nixpkgs.nixlore.dev>
In-Reply-To: <5481@nixpkgs.nixlore.dev>
References: <5481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5481/commits/247cc8b9ef1eae100a9ac5389e058b453557d976
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/parsing/hammer/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/parsing/hammer/default.nix b/pkgs/development/tools/parsing/hammer/default.nix
index 7dbbf10b486c..f04d773c374b 100644
--- a/pkgs/development/tools/parsing/hammer/default.nix
+++ b/pkgs/development/tools/parsing/hammer/default.nix
@@ -6,8 +6,8 @@ stdenv.mkDerivation rec {
 
   src = fetchgit {
     url = "git://github.com/UpstandingHackers/hammer";
-    sha256 = "1v8f2a6bgjgdkhbqz751bqjlwb9lmqn5x63xcskwcl2b9n36vqi9";
-    rev = "e7aa73446e23f4af2fce5f88572aae848f212c16";
+    sha256 = "18bb0p896ch4crhcfxpbvpc17wg8gzv8696pcc51i34mza76jiz9";
+    rev = "47f34b81e4de834fd3537dd71928c4f3cdb7f533";
   };
 
   buildInputs = [ glib pkgconfig python scons ];
@@ -26,4 +26,4 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2;
     platforms = platforms.linux;
     };
-}
\ No newline at end of file
+}
