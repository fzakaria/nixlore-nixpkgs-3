From: "Mathias Schreck" <schreck.mathias@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jenkins: 2.95 -> 2.101
Date: Fri, 12 Jan 2018 16:03:18 +0000
Message-ID: <33791.patch.4eba35bc9da0@nixpkgs.nixlore.dev>
In-Reply-To: <33791@nixpkgs.nixlore.dev>
References: <33791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33791/commits/4eba35bc9da0ceaa25d2ff6b5468572da6643da7
X-GitHub-Login: lo1tuma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/continuous-integration/jenkins/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/continuous-integration/jenkins/default.nix b/pkgs/development/tools/continuous-integration/jenkins/default.nix
index f44187a0ac16..399fc62bd172 100644
--- a/pkgs/development/tools/continuous-integration/jenkins/default.nix
+++ b/pkgs/development/tools/continuous-integration/jenkins/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   name = "jenkins-${version}";
-  version = "2.95";
+  version = "2.101";
 
   src = fetchurl {
     url = "http://mirrors.jenkins-ci.org/war/${version}/jenkins.war";
-    sha256 = "08pmsxsk5qbs7h3m1ya7xbik95n58ak8m4p01y97l49kc70bj2hv";
+    sha256 = "0ragl8hhdlx2zpjzrx3xsvr5i0fvgshgbkqx0h48hgm73pf99227";
   };
 
   buildCommand = ''
