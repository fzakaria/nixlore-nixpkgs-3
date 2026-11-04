From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.ufo5260987423.magic-scheme: 0.0.17 -> 0.0.20
Date: Wed, 04 Nov 2026 23:05:51 +0000
Message-ID: <583369.patch.b7bae20cbe07@nixpkgs.nixlore.dev>
In-Reply-To: <583369@nixpkgs.nixlore.dev>
References: <583369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583369/commits/b7bae20cbe0712131d3f5c2aa74e715727852213
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/ufo5260987423.magic-scheme/default.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/ufo5260987423.magic-scheme/default.nix b/pkgs/applications/editors/vscode/extensions/ufo5260987423.magic-scheme/default.nix
index edac958c425a..ac8024a0d29a 100644
--- a/pkgs/applications/editors/vscode/extensions/ufo5260987423.magic-scheme/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/ufo5260987423.magic-scheme/default.nix
@@ -12,8 +12,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     publisher = "ufo5260987423";
     name = "magic-scheme";
-    version = "0.0.17";
-    hash = "sha256-pG1TfSXdpGXrS3SG28k/p3p2/kkUezhzAqRePp6k4wA=";
+    version = "0.0.20";
+    hash = "sha256-ZK5sPCI8kG3Z39UsUkzexzVIKPKwNf8YCvGMmgmUHKM=";
   };
 
   postInstall = ''
