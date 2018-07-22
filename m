From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] python: ftfy: 4.4.3 -> 5.4.1
Date: Sun, 22 Jul 2018 14:38:36 +0000
Message-ID: <43969.patch.8eceecff7a0c@nixpkgs.nixlore.dev>
In-Reply-To: <43969@nixpkgs.nixlore.dev>
References: <43969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43969/commits/8eceecff7a0c6db00207d5a496a8b5c9565f6467
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ftfy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ftfy/default.nix b/pkgs/development/python-modules/ftfy/default.nix
index d2e806e43b90..1a62548e074b 100644
--- a/pkgs/development/python-modules/ftfy/default.nix
+++ b/pkgs/development/python-modules/ftfy/default.nix
@@ -9,7 +9,7 @@
 buildPythonPackage rec {
   pname = "ftfy";
 
-  version = "4.4.3";
+  version = "5.4.1";
   # ftfy v5 only supports python3. Since at the moment the only
   # packages that use ftfy are spacy and textacy which both support
   # python 2 and 3, they have pinned ftfy to the v4 branch.
@@ -18,7 +18,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "152xdb56rhs1q4r0ck1n557sbphw7zq18r75a7kkd159ckdnc01w";
+    sha256 = "619e68f9844cadd03e0d835e9b6790b2399357100c57fddae14d93a8de81e114";
   };
 
   propagatedBuildInputs = [ html5lib wcwidth ];
