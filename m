From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] vimPlugins.diffbandit-nvim: 0.5.0 -> 0.6.0
Date: Mon, 28 Dec 2026 11:33:11 +0000
Message-ID: <608427.patch.5405dc6935d1@nixpkgs.nixlore.dev>
In-Reply-To: <608427@nixpkgs.nixlore.dev>
References: <608427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608427/commits/5405dc6935d111b705499756886ff2e207f3322b
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/CoreyKaylor/diffbandit.nvim/releases/tag/v0.6.0
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index c566ed6f62be..f3a6017b5a87 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -5350,12 +5350,12 @@ final: prev: {
 
   diffbandit-nvim = buildVimPlugin {
     pname = "diffbandit.nvim";
-    version = "0.5.0";
+    version = "0.6.0";
     src = fetchFromGitHub {
       owner = "CoreyKaylor";
       repo = "diffbandit.nvim";
-      tag = "v0.5.0";
-      hash = "sha256-n8tUn0i2jyTj6SHSaBumeYpRWZXWj8q0qHogRStQCwo=";
+      tag = "v0.6.0";
+      hash = "sha256-WrQUyJhFzZdVYklxzFTJ/FXUwfskawBQMDpF8ncAm9U=";
     };
     meta.homepage = "https://github.com/CoreyKaylor/diffbandit.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
