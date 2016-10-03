From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bean-add: 2016-10-01 -> 2016-10-03
Date: Mon, 03 Oct 2016 07:47:13 +0000
Message-ID: <19186.patch.c22bf45fa166@nixpkgs.nixlore.dev>
In-Reply-To: <19186@nixpkgs.nixlore.dev>
References: <19186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19186/commits/c22bf45fa166b28574b38973bbe4e409d5b92858
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/beancount/bean-add.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/office/beancount/bean-add.nix b/pkgs/applications/office/beancount/bean-add.nix
index fea82274bb91..ca003da9c46b 100644
--- a/pkgs/applications/office/beancount/bean-add.nix
+++ b/pkgs/applications/office/beancount/bean-add.nix
@@ -1,13 +1,13 @@
 { stdenv, fetchFromGitHub, python3Packages }:
 
 stdenv.mkDerivation rec {
-  name = "bean-add-2016-10-01";
+  name = "bean-add-2016-10-03";
 
   src = fetchFromGitHub {
     owner = "simon-v";
     repo = "bean-add";
-    rev = "ea0c21090a9af171e60f325a3a4de810a565aba7";
-    sha256 = "11xx3p29z40xwc9m9ajn1lrkphyyi6kr9ww7f761lj3y8h7q5jcr";
+    rev = "41deacc09b992db5eede34fefbfb2c0faeba1652";
+    sha256 = "09xdsskk5rc3xsf1v1vq7nkdxrxy8w2fixx2vdv8c97ak6a4hrca";
   };
 
   propagatedBuildInputs = with python3Packages; [ python readline ];
