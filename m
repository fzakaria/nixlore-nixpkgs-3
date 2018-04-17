From: "Gol D. Roger" <rogergthepirateking@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tortoisehg: 4.5.2 -> 4.5.3
Date: Tue, 17 Apr 2018 17:12:28 +0000
Message-ID: <39081.patch.7c8059065f91@nixpkgs.nixlore.dev>
In-Reply-To: <39081@nixpkgs.nixlore.dev>
References: <39081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39081/commits/7c8059065f916486ae35623bd8d8e1652e7e6876
X-GitHub-Login: KingOfThePirates
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/tortoisehg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/tortoisehg/default.nix b/pkgs/applications/version-management/tortoisehg/default.nix
index 3f33410f1b1b..26587876b065 100644
--- a/pkgs/applications/version-management/tortoisehg/default.nix
+++ b/pkgs/applications/version-management/tortoisehg/default.nix
@@ -2,11 +2,11 @@
 
 python2Packages.buildPythonApplication rec {
     name = "tortoisehg-${version}";
-    version = "4.5.2";
+    version = "4.5.3";
 
     src = fetchurl {
       url = "https://bitbucket.org/tortoisehg/targz/downloads/${name}.tar.gz";
-      sha256 = "0q12zjpgafdch4ns31k4afy25g837xm7v2qwj62806l2dz4rm4h9";
+      sha256 = "1lfv3v9a0azdgixspacqamdv0fmf4d7cvh796i6qiv9qnc65xj97";
     };
 
     pythonPath = with python2Packages; [ pyqt4 mercurial qscintilla iniparse ];
