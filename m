From: "William Brockhus" <pickeringw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/17] octoprint.plugins.stlviewer: 0.4.2 -> 0.4.3
Date: Tue, 15 Sep 2026 07:05:21 +0000
Message-ID: <563470.patch.5e6639eaa323@nixpkgs.nixlore.dev>
In-Reply-To: <563470@nixpkgs.nixlore.dev>
References: <563470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563470/commits/5e6639eaa3237720e53aa6da519d2e059705f770
X-GitHub-Login: YodaDaCoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jneilliii/OctoPrint-STLViewer/compare/0.4.2...0.4.3

Assisted-by: Claude Code (claude-sonnet-5)
---
 pkgs/by-name/oc/octoprint/plugins.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/octoprint/plugins.nix b/pkgs/by-name/oc/octoprint/plugins.nix
index 9e7afe34c9f3..6bd7151a9fd3 100644
--- a/pkgs/by-name/oc/octoprint/plugins.nix
+++ b/pkgs/by-name/oc/octoprint/plugins.nix
@@ -515,14 +515,14 @@ in
 
   stlviewer = buildPlugin rec {
     pname = "stlviewer";
-    version = "0.4.2";
+    version = "0.4.3";
     format = "setuptools";
 
     src = fetchFromGitHub {
       owner = "jneilliii";
       repo = "OctoPrint-STLViewer";
       tag = version;
-      sha256 = "sha256-S7zjEbyo59OJpa7INCv1o4ybQ+Sy6a3EJ5AJ6wiBe1Y=";
+      sha256 = "sha256-mCrh8JrCSdrvlYVpCayMXmvdM3yWISB2aMD1mlUkdi8=";
     };
 
     meta = {
