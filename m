From: =?utf-8?q?Maxime_D=C3=A9n=C3=A8s?= <mail@maximedenes.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] coqPackages.ssreflect: 1.6.1 -> 1.6.2
Date: Sun, 22 Oct 2017 15:17:25 +0000
Message-ID: <30690.patch.dd559ebbc419@nixpkgs.nixlore.dev>
In-Reply-To: <30690@nixpkgs.nixlore.dev>
References: <30690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30690/commits/dd559ebbc419f7f18665e3c8b83e4a19e70bcec8
X-GitHub-Login: maximedenes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/ssreflect/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/coq-modules/ssreflect/default.nix b/pkgs/development/coq-modules/ssreflect/default.nix
index 352b98ab88b9..054c9aad71f9 100644
--- a/pkgs/development/coq-modules/ssreflect/default.nix
+++ b/pkgs/development/coq-modules/ssreflect/default.nix
@@ -2,9 +2,9 @@
 
 let param =
   {
-    version = "1.6.1";
-    url = https://github.com/math-comp/math-comp/archive/mathcomp-1.6.1.tar.gz;
-    sha256 = "1j9ylggjzrxz1i2hdl2yhsvmvy5z6l4rprwx7604401080p5sgjw";
+    version = "1.6.2";
+    url = https://github.com/math-comp/math-comp/archive/mathcomp-1.6.2.tar.gz;
+    sha256 = "0lg5ncr7p4y8qqq6pfw6brqc6a9xzlfa0drprwfdn0rnyaq5nca6";
   }; in
 
 callPackage ./generic.nix {
