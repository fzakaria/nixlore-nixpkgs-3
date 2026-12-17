From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] vimPlugins.nvim-lspconfig: 2.13.0 -> 2.14.0
Date: Thu, 17 Dec 2026 10:39:41 +0000
Message-ID: <603633.patch.89362470334c@nixpkgs.nixlore.dev>
In-Reply-To: <603633@nixpkgs.nixlore.dev>
References: <603633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603633/commits/89362470334cc87b538ff2c7071577e6e69542e1
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/neovim/nvim-lspconfig/releases/tag/v2.14.0
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index b5e9177e10d8..0f646f5bb407 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -13469,12 +13469,12 @@ final: prev: {
 
   nvim-lspconfig = buildVimPlugin {
     pname = "nvim-lspconfig";
-    version = "2.13.0";
+    version = "2.14.0";
     src = fetchFromGitHub {
       owner = "neovim";
       repo = "nvim-lspconfig";
-      tag = "v2.13.0";
-      hash = "sha256-FywWiEGEuauWQzOONBLwxzc5cPfrMT/v2b6CTcYj7Nw=";
+      tag = "v2.14.0";
+      hash = "sha256-nQDbHD1Pu3GeyKj3/DTAfKRDEigRdNgxtEIgF45JGow=";
     };
     meta.homepage = "https://github.com/neovim/nvim-lspconfig/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
