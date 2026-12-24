From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] vimPlugins.lazydev-nvim: 1.10.0-unstable-2026-03-14 -> 1.11.0
Date: Thu, 24 Dec 2026 10:41:55 +0000
Message-ID: <606850.patch.1b07aee76c3d@nixpkgs.nixlore.dev>
In-Reply-To: <606850@nixpkgs.nixlore.dev>
References: <606850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606850/commits/1b07aee76c3dd1b3928e8cfd03926be76d93279a
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/folke/lazydev.nvim/releases/tag/v1.11.0
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 72b29f607b57..22afd0ce55c0 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -8799,12 +8799,12 @@ final: prev: {
 
   lazydev-nvim = buildVimPlugin {
     pname = "lazydev.nvim";
-    version = "1.10.0-unstable-2026-03-14";
+    version = "1.11.0";
     src = fetchFromGitHub {
       owner = "folke";
       repo = "lazydev.nvim";
-      rev = "ff2cbcba459b637ec3fd165a2be59b7bbaeedf0d";
-      hash = "sha256-Tsg1wNdySi6nK00sq1qDBRkRRlpdMCXVToDJ1SiqnPQ=";
+      tag = "v1.11.0";
+      hash = "sha256-QjcIQxkAOotMKaTS2fOG8P5V+XPYaFx/uG5bER79CTI=";
     };
     meta.homepage = "https://github.com/folke/lazydev.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
