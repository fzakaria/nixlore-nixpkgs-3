From: "Augustin Borsu" <a.borsu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jenkins ci: 1.638 -> 1.643
Date: Wed, 23 Dec 2015 14:48:48 +0000
Message-ID: <11905.patch.170f91a249f1@nixpkgs.nixlore.dev>
In-Reply-To: <11905@nixpkgs.nixlore.dev>
References: <11905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11905/commits/170f91a249f1a2b921629bda0bfb3a46bf3dd9c3
X-GitHub-Login: aborsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/continuous-integration/jenkins/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/continuous-integration/jenkins/default.nix b/pkgs/development/tools/continuous-integration/jenkins/default.nix
index edc551a70541..e18d2dd4b475 100644
--- a/pkgs/development/tools/continuous-integration/jenkins/default.nix
+++ b/pkgs/development/tools/continuous-integration/jenkins/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   name = "jenkins-${version}";
-  version = "1.638";
+  version = "1.643";
 
   src = fetchurl {
     url = "http://mirrors.jenkins-ci.org/war/${version}/jenkins.war";
-    sha256 = "1kbx9n2hj8znw0ykvgvrlf2v472f1nkdwix6a2v4rjxkgmghxmh8";
+    sha256 = "b8c6387e56d04a0a4a7ec8d9dacd379fbd5d4001d01fdfcd443f9864809f9293";
   };
   meta = with stdenv.lib; {
     description = "An extendable open source continuous integration server";
