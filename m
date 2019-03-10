From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kdeFrameworks: update kirigami2 and plasma-framework to 5.56.1
Date: Sun, 10 Mar 2019 01:29:57 +0000
Message-ID: <57199.patch.2092c7541310@nixpkgs.nixlore.dev>
In-Reply-To: <57199@nixpkgs.nixlore.dev>
References: <57199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57199/commits/2092c75413108c02cbfa62671b76f95c03566fa1
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They're special and get point releases, apparently :)
---
 .../libraries/kde-frameworks/srcs.nix            | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/libraries/kde-frameworks/srcs.nix b/pkgs/development/libraries/kde-frameworks/srcs.nix
index 14db306012e1..80431100b1c6 100644
--- a/pkgs/development/libraries/kde-frameworks/srcs.nix
+++ b/pkgs/development/libraries/kde-frameworks/srcs.nix
@@ -323,11 +323,11 @@
     };
   };
   kirigami2 = {
-    version = "5.56.0";
+    version = "5.56.1";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.56/kirigami2-5.56.0.tar.xz";
-      sha256 = "0pbyr50anbzrqmw1rzf46dck9gsrfs7zxw5jlcax98bpsajix87y";
-      name = "kirigami2-5.56.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.56/kirigami2-5.56.1.tar.xz";
+      sha256 = "0npq65kslwkdsylmv5hgcqsa5i9386dmnx8ig79rlf3409awn2f8";
+      name = "kirigami2-5.56.1.tar.xz";
     };
   };
   kitemmodels = {
@@ -563,11 +563,11 @@
     };
   };
   plasma-framework = {
-    version = "5.56.0";
+    version = "5.56.1";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.56/plasma-framework-5.56.0.tar.xz";
-      sha256 = "0hw90975c00v5v4xhs18w5gnklwhnygk6jls3n132xflilgc5k0a";
-      name = "plasma-framework-5.56.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.56/plasma-framework-5.56.1.tar.xz";
+      sha256 = "0wn7q2cfrgzcprzgqj1d4calc0mmrrn615698fish7x9s1n7ag6w";
+      name = "plasma-framework-5.56.1.tar.xz";
     };
   };
   prison = {
