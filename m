From: "Alexey Shmalko" <rasen.dubi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpputest: 3.7.2 -> 3.8
Date: Wed, 01 Jun 2016 15:59:48 +0000
Message-ID: <15902.patch.1177d734e48a@nixpkgs.nixlore.dev>
In-Reply-To: <15902@nixpkgs.nixlore.dev>
References: <15902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15902/commits/1177d734e48a845a84ac2d30782bc3581e34c551
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/cpputest/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/cpputest/default.nix b/pkgs/development/libraries/cpputest/default.nix
index 6494a0428e0a..56154c060d1e 100644
--- a/pkgs/development/libraries/cpputest/default.nix
+++ b/pkgs/development/libraries/cpputest/default.nix
@@ -1,12 +1,12 @@
 {stdenv, fetchurl}:
 
 stdenv.mkDerivation rec {
-  version = "3.7.2";
+  version = "3.8";
   name = "cpputest-${version}";
 
   src = fetchurl {
-    url = "https://github.com/cpputest/cpputest/releases/download/${version}/${name}.tar.gz";
-    sha256 = "0lwn226d8mrppdyzcvr08vsnnp6h0mpy5kz5a475ish87az00pcc";
+    url = "https://github.com/cpputest/cpputest/releases/download/v${version}/${name}.tar.gz";
+    sha256 = "0mk48xd3klyqi7wf3f4wn4zqxxzmvrhhl32r25jzrixzl72wq7f8";
   };
 
   meta = {
