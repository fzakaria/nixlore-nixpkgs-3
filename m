From: "sebsgent" <sebsgent@seberm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nbxplorer: 2.6.25 -> 2.6.27
Date: Mon, 28 Dec 2026 13:34:42 +0000
Message-ID: <608488.patch.02db246a96ed@nixpkgs.nixlore.dev>
In-Reply-To: <608488@nixpkgs.nixlore.dev>
References: <608488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608488/commits/02db246a96ed82e51dfa498cb61528edccba0ac0
X-GitHub-Login: sebsgent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/btcpayserver/NBXplorer/compare/v2.6.25...v2.6.27

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/nb/nbxplorer/deps.json   | 8 ++++----
 pkgs/by-name/nb/nbxplorer/package.nix | 4 ++--
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/nb/nbxplorer/deps.json b/pkgs/by-name/nb/nbxplorer/deps.json
index 6174b31f40e0..7379bc987c08 100644
--- a/pkgs/by-name/nb/nbxplorer/deps.json
+++ b/pkgs/by-name/nb/nbxplorer/deps.json
@@ -31,13 +31,13 @@
   },
   {
     "pname": "NBitcoin",
-    "version": "10.0.24",
-    "hash": "sha256-H589BWOjDBUzgbevP1e6Nix1mEHUMlg0StgWJgk6WYk="
+    "version": "10.0.26",
+    "hash": "sha256-8J3u8p8Yj2O7tc3u5eEE/GKTfXC1ffw7c/RsfNgBmX0="
   },
   {
     "pname": "NBitcoin.Altcoins",
-    "version": "6.0.14",
-    "hash": "sha256-ASVl9FCxBJbXq6Da7Km156Swrojv+aV5aGDTxtA+pS4="
+    "version": "6.0.16",
+    "hash": "sha256-EHVhNJqN/6p40qEeY8bOHbrI7pVGncCkZO3QDwMlJ60="
   },
   {
     "pname": "NETStandard.Library.Ref",
diff --git a/pkgs/by-name/nb/nbxplorer/package.nix b/pkgs/by-name/nb/nbxplorer/package.nix
index af4758f8be29..15034e43cb28 100644
--- a/pkgs/by-name/nb/nbxplorer/package.nix
+++ b/pkgs/by-name/nb/nbxplorer/package.nix
@@ -7,13 +7,13 @@
 
 buildDotnetModule rec {
   pname = "nbxplorer";
-  version = "2.6.25";
+  version = "2.6.27";
 
   src = fetchFromGitHub {
     owner = "btcpayserver";
     repo = "NBXplorer";
     tag = "v${version}";
-    hash = "sha256-lAd9eYaL1+7FBulpxGwsacY/6ntOnlSnOzbnXzfpix8=";
+    hash = "sha256-+mNBbqAtf1GFryg1/W1WZTOVwl6AuvigiSR56I3hlmY=";
   };
 
   projectFile = "NBXplorer/NBXplorer.csproj";
