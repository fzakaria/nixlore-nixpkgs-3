From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/54] vimPlugins.project-nvim: 6.6.2-1 -> 6.7.0-1
Date: Mon, 21 Dec 2026 11:44:55 +0000
Message-ID: <605465.patch.3bd9b82baaff@nixpkgs.nixlore.dev>
In-Reply-To: <605465@nixpkgs.nixlore.dev>
References: <605465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605465/commits/3bd9b82baaff585a06bd6cc65f62d99eece9b3bb
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/DrKJeff16/project.nvim/releases/tag/v6.7.0-1
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 0c120d669f1e..0e7fbdb22d3d 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -15431,12 +15431,12 @@ final: prev: {
 
   project-nvim = buildVimPlugin {
     pname = "project.nvim";
-    version = "6.6.2-1";
+    version = "6.7.0-1";
     src = fetchFromGitHub {
       owner = "DrKJeff16";
       repo = "project.nvim";
-      tag = "v6.6.2-1";
-      hash = "sha256-BMcFGKtfs2zTAffmRiINRNscB4YdNUJpRcqYWqzMcqE=";
+      tag = "v6.7.0-1";
+      hash = "sha256-HE4rmP/L+wTfe2LxSMa/Jl8+O7/QmuykdyCyBVTHRxM=";
     };
     meta.homepage = "https://github.com/DrKJeff16/project.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
