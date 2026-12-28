From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] vimPlugins.coerce-nvim: 6.0.1 -> 7.1.0
Date: Mon, 28 Dec 2026 11:33:10 +0000
Message-ID: <608427.patch.04261bbc2d84@nixpkgs.nixlore.dev>
In-Reply-To: <608427@nixpkgs.nixlore.dev>
References: <608427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608427/commits/04261bbc2d8420b99841c1c180240a55e1d6a82d
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/gregorias/coerce.nvim/tree/v7.1.0
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 9aa6587a904e..c566ed6f62be 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -3737,12 +3737,12 @@ final: prev: {
 
   coerce-nvim = buildVimPlugin {
     pname = "coerce.nvim";
-    version = "6.0.1";
+    version = "7.1.0";
     src = fetchFromGitHub {
       owner = "gregorias";
       repo = "coerce.nvim";
-      tag = "v6.0.1";
-      hash = "sha256-KzCvXu6H745Xll2KbrX1uvSo/PdDawJvqOAkPSy4RG8=";
+      tag = "v7.1.0";
+      hash = "sha256-Co2eJr3wrY6EWFhTbHcjUH98xeb+uCUFGQR1YSK60yM=";
     };
     meta.homepage = "https://github.com/gregorias/coerce.nvim/";
     meta.license = getLicenseFromSpdxId "GPL-3.0-only";
