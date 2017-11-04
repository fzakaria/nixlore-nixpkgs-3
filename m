From: "gjeusel" <jeusel.guillaume@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tortoisehg: 4.1.1 -> 4.3.1
Date: Sat, 04 Nov 2017 11:13:50 +0000
Message-ID: <31240.patch.ba885e1d7dec@nixpkgs.nixlore.dev>
In-Reply-To: <31240@nixpkgs.nixlore.dev>
References: <31240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31240/commits/ba885e1d7decd14dd70c1602a208eda4d2b352cb
X-GitHub-Login: gjeusel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: gjeusel <jeusel.guillaume@gmail.com>
---
 pkgs/applications/version-management/tortoisehg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/tortoisehg/default.nix b/pkgs/applications/version-management/tortoisehg/default.nix
index 1a0c506a19d4..6466e5ab0ae5 100644
--- a/pkgs/applications/version-management/tortoisehg/default.nix
+++ b/pkgs/applications/version-management/tortoisehg/default.nix
@@ -2,11 +2,11 @@
 
 python2Packages.buildPythonApplication rec {
     name = "tortoisehg-${version}";
-    version = "4.1.1";
+    version = "4.3.1";
 
     src = fetchurl {
       url = "https://bitbucket.org/tortoisehg/targz/downloads/${name}.tar.gz";
-      sha256 = "14fy5p5hx4iij5kyma9679nrprd9lsjr6j047bfyfrwa3l4knj2g";
+      sha256 = "0lxppjdqjmwl5y8fmp2am0my7a3mks811yg4fff7cx0569hdp62n";
     };
 
     pythonPath = with python2Packages; [ pyqt4 mercurial qscintilla iniparse ];
