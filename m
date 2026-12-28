From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] vimPlugins.atlas-nvim: 0.9.4 -> 0.9.8
Date: Mon, 28 Dec 2026 11:33:09 +0000
Message-ID: <608427.patch.f85a72c1bc18@nixpkgs.nixlore.dev>
In-Reply-To: <608427@nixpkgs.nixlore.dev>
References: <608427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608427/commits/f85a72c1bc18a56569d2f177bffa139def11a5d3
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/emrearmagan/atlas.nvim/releases/tag/0.9.8
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 471707a3fa9c..9aa6587a904e 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -1289,12 +1289,12 @@ final: prev: {
 
   atlas-nvim = buildVimPlugin {
     pname = "atlas.nvim";
-    version = "0.9.4";
+    version = "0.9.8";
     src = fetchFromGitHub {
       owner = "emrearmagan";
       repo = "atlas.nvim";
-      tag = "0.9.4";
-      hash = "sha256-MvuWgbVPKGXeUrGOWEpiQVd294DsoAsvHiukFCmtqDU=";
+      tag = "0.9.8";
+      hash = "sha256-Zgwyf/6raN/JJw+7gmMKB+zn5kNvNrfV/nA4ZclP1Jw=";
     };
     meta.homepage = "https://github.com/emrearmagan/atlas.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
