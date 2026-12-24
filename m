From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] vimPlugins.blink-cmp-npm-nvim: 0.4.0 -> 0.4.1
Date: Thu, 24 Dec 2026 10:41:53 +0000
Message-ID: <606850.patch.1d25555350f1@nixpkgs.nixlore.dev>
In-Reply-To: <606850@nixpkgs.nixlore.dev>
References: <606850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606850/commits/1d25555350f1c724d2527158477317d209246b8c
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/alexandre-abrioux/blink-cmp-npm.nvim/releases/tag/v0.4.1
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 7a7629e236d6..8fda0f6c08b1 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -1961,12 +1961,12 @@ final: prev: {
 
   blink-cmp-npm-nvim = buildVimPlugin {
     pname = "blink-cmp-npm.nvim";
-    version = "0.4.0";
+    version = "0.4.1";
     src = fetchFromGitHub {
       owner = "alexandre-abrioux";
       repo = "blink-cmp-npm.nvim";
-      tag = "v0.4.0";
-      hash = "sha256-zxE+99DEv32dUSGq+KiI4+gkVP2U07XoW8TOYLcoMc8=";
+      tag = "v0.4.1";
+      hash = "sha256-rW3B0jqbTQmTLmlXzpIlUGLf5D8lR6LdxUpUmx5GnsU=";
     };
     meta.homepage = "https://github.com/alexandre-abrioux/blink-cmp-npm.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
