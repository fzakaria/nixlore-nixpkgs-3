From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ponyc: 0.28.1 -> 0.29.0
Date: Tue, 09 Jul 2019 10:09:27 +0000
Message-ID: <64477.patch.99cacf0b8d12@nixpkgs.nixlore.dev>
In-Reply-To: <64477@nixpkgs.nixlore.dev>
References: <64477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64477/commits/99cacf0b8d12fee7423e2867395ad71ba4075f14
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.ponylang.io/blog/2019/07/0.29.0-released/
---
 pkgs/development/compilers/ponyc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/ponyc/default.nix b/pkgs/development/compilers/ponyc/default.nix
index e16e2c514a85..5b9e9661b0c5 100644
--- a/pkgs/development/compilers/ponyc/default.nix
+++ b/pkgs/development/compilers/ponyc/default.nix
@@ -3,13 +3,13 @@
 
 stdenv.mkDerivation ( rec {
   pname = "ponyc";
-  version = "0.28.1";
+  version = "0.29.0";
 
   src = fetchFromGitHub {
     owner = "ponylang";
     repo = pname;
     rev = version;
-    sha256 = "1yi41a03039yz9rf34l9iq8haf5vb6gwzplr04rahfhd8xsd38gq";
+    sha256 = "0xylj8rbw764fdgda4c1fwc78xgfzy5gaih8zpfaiacak73c77wb";
   };
 
   buildInputs = [ llvm makeWrapper which ];
