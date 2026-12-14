From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] vimPlugins: update on 2026-12-14
Date: Mon, 14 Dec 2026 17:16:04 +0000
Message-ID: <602402.patch.c0b0c959a76f@nixpkgs.nixlore.dev>
In-Reply-To: <602402@nixpkgs.nixlore.dev>
References: <602402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602402/commits/c0b0c959a76fe48e04b8547d0e83971126c211c6
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/generated.nix         | 250 +++++++++---------
 1 file changed, 125 insertions(+), 125 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index aaccd1440c48..410de4f6c41e 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -461,12 +461,12 @@ final: prev: {
 
   SchemaStore-nvim = buildVimPlugin {
     pname = "SchemaStore.nvim";
-    version = "0-unstable-2026-12-09";
+    version = "0-unstable-2026-12-13";
     src = fetchFromGitHub {
       owner = "b0o";
       repo = "SchemaStore.nvim";
-      rev = "966d58c6cf5007a5ba3f668956a8a14c98aac34a";
-      hash = "sha256-tA+nbHyWB+VikMyl/FDI7aFJ2JhSM6p34c5jB9+dMw0=";
+      rev = "fedd44cc5302fb574bee8342e076df752d3873e8";
+      hash = "sha256-vHfoxRHXGYcspPiG6gTa/U1Q8lAmshgHYNthzg/Gc5k=";
     };
     meta.homepage = "https://github.com/b0o/SchemaStore.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -643,12 +643,12 @@ final: prev: {
 
   YouCompleteMe = buildVimPlugin {
     pname = "YouCompleteMe";
-    version = "0-unstable-2026-07-03";
+    version = "0-unstable-2026-12-11";
     src = fetchFromGitHub {
       owner = "ycm-core";
       repo = "YouCompleteMe";
-      rev = "d4c91430b70a21ce471c8572400b647d313995b4";
-      hash = "sha256-G/xFHsu2HveQDpFGCQY99Z5KGrIcJaLs7Jq9a1PuYJY=";
+      rev = "bbbf631c968a86d2af085baf81c96c5482696371";
+      hash = "sha256-ZIRpoegtWK3+o4QEdayfOSY+arYiHgQ5z34KCyBvxbQ=";
       fetchSubmodules = true;
     };
     meta.homepage = "https://github.com/ycm-core/YouCompleteMe/";
@@ -925,12 +925,12 @@ final: prev: {
 
   alpha-nvim = buildVimPlugin {
     pname = "alpha-nvim";
-    version = "0-unstable-2026-12-03";
+    version = "0-unstable-2026-12-10";
     src = fetchFromGitHub {
       owner = "goolord";
       repo = "alpha-nvim";
-      rev = "ca9234193c87a12e2482649d3f08f2447f76ef08";
-      hash = "sha256-NEDd5M2kaj/istwer2odo+RjT+iFBAQg6RuwVyu5Yqw=";
+      rev = "764cb9e230ac64c22074085a89dfc2b59ef42ea0";
+      hash = "sha256-/5sZSonbTFupTCpIz+wPsrhAQN99A002wh3quMknNJQ=";
     };
     meta.homepage = "https://github.com/goolord/alpha-nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -3541,12 +3541,12 @@ final: prev: {
 
   coc-nvim = buildVimPlugin {
     pname = "coc.nvim";
-    version = "0.0.82-unstable-2026-12-07";
+    version = "0.0.82-unstable-2026-12-11";
     src = fetchFromGitHub {
       owner = "neoclide";
       repo = "coc.nvim";
-      rev = "125ffd15c0c98074a8ff16ca0caf08926ced7ed8";
-      hash = "sha256-wyUuSz/ukJ3VPFz+bMIqbqiV78jw7XfzvJ0rdyed6LY=";
+      rev = "5f73f170e3954705abf4b943cca3ef79965af76d";
+      hash = "sha256-vismyjOZANjuTc+tFJfJ1BbLWkiPDxPfPIJDooZBxik=";
     };
     meta.homepage = "https://github.com/neoclide/coc.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -4059,12 +4059,12 @@ final: prev: {
 
   conform-nvim = buildVimPlugin {
     pname = "conform.nvim";
-    version = "9.1.0-unstable-2026-12-09";
+    version = "9.1.0-unstable-2026-12-13";
     src = fetchFromGitHub {
       owner = "stevearc";
       repo = "conform.nvim";
-      rev = "a4938f667f36de219b97becb363c6d2296150ef2";
-      hash = "sha256-4DEh636DNtCnICt6j8OxUuvVFr+63lACRPm11zIfXn8=";
+      rev = "d016443b1275c990cb7b278777e1129ee403191f";
+      hash = "sha256-H+dMabvktcebpdmAZCqUfXZ5ZT8C3lEyCzFhEoLJXbw=";
       fetchSubmodules = true;
     };
     meta.homepage = "https://github.com/stevearc/conform.nvim/";
@@ -5560,12 +5560,12 @@ final: prev: {
 
   easy-dotnet-nvim = buildVimPlugin {
     pname = "easy-dotnet.nvim";
-    version = "0-unstable-2026-12-07";
+    version = "0-unstable-2026-12-12";
     src = fetchFromGitHub {
       owner = "GustavEikaas";
       repo = "easy-dotnet.nvim";
-      rev = "775a0771b041a327b91bd032409d72c51964ef12";
-      hash = "sha256-AHjvzNGwuRAxmEYPSuHU8KKEb62Wdne0psoCZ8QKvXU=";
+      rev = "026108caa2ab3557dc7137709d2f1d3e1d4b1595";
+      hash = "sha256-h/47Y9RWkNZqZEI9eMVqzWbCnvIZmCoOsURx4TIJU9o=";
     };
     meta.homepage = "https://github.com/GustavEikaas/easy-dotnet.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -5616,12 +5616,12 @@ final: prev: {
 
   edge = buildVimPlugin {
     pname = "edge";
-    version = "0.2.3-unstable-2026-01-21";
+    version = "0.2.3-unstable-2026-12-14";
     src = fetchFromGitHub {
       owner = "sainnhe";
       repo = "edge";
-      rev = "7ec78c21bd8f0b2b0b47043bb1e730c561647c72";
-      hash = "sha256-05fAaaaoaIrmwTFdrkX2rQX8X7AyOGLOcnz5HaoQB9Y=";
+      rev = "b0b2253c256df7b1fb446b91e62302e994b53b81";
+      hash = "sha256-IBbuckAoVeXqjZeq7Ovdpb4ipNByFLB9VevXHqfcDGw=";
     };
     meta.homepage = "https://github.com/sainnhe/edge/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -5842,12 +5842,12 @@ final: prev: {
 
   eva01-vim = buildVimPlugin {
     pname = "eva01.vim";
-    version = "1.1.1-unstable-2026-09-05";
+    version = "1.1.1-unstable-2026-12-14";
     src = fetchFromGitHub {
       owner = "hachy";
       repo = "eva01.vim";
-      rev = "59fb507edc847523ff01df4cd058405876e1a415";
-      hash = "sha256-yOLveYywRsSCFSvuCOnU2n9tEAwbPjX3Fe4bSQbV/8I=";
+      rev = "bfab57cf115ab21b8500577920adbab0d1820aba";
+      hash = "sha256-8nmLPZfD07Fu04k5/Vzb2dMCDMxE1Vs/mUNIj4n2Nb8=";
     };
     meta.homepage = "https://github.com/hachy/eva01.vim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -5856,12 +5856,12 @@ final: prev: {
 
   everforest = buildVimPlugin {
     pname = "everforest";
-    version = "0.3.0-unstable-2026-06-08";
+    version = "0.3.0-unstable-2026-12-14";
     src = fetchFromGitHub {
       owner = "sainnhe";
       repo = "everforest";
-      rev = "85a86eb62409e3ec88713bff3d1b9d7374e112e4";
-      hash = "sha256-286paC/KOSs9XU4k9q8DMVsi84V9LGT22Z4RzFKVSbM=";
+      rev = "755cfac99d7390ca5c23de120a5145267e73f496";
+      hash = "sha256-k3xxlrSfF9cJX/CTus/tsj/jk1iukdOzToGvhevN5/Q=";
     };
     meta.homepage = "https://github.com/sainnhe/everforest/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -6879,11 +6879,11 @@ final: prev: {
 
   gitlab-vim = buildVimPlugin {
     pname = "gitlab.vim";
-    version = "1.1.0-unstable-2026-12-09";
+    version = "1.1.0-unstable-2026-12-11";
     src = fetchgit {
       url = "https://gitlab.com/gitlab-org/editor-extensions/gitlab.vim";
-      rev = "5bee87b531b2787a654c7ae630c3ef1cb2ce8ea5";
-      hash = "sha256-E7K/pQKYJ4TaxO0eTBr+9trepi+s/IxlKgdD+7Nqea0=";
+      rev = "23eebe2bb9fc3c092f4b7fd79fbc925dce3ca91d";
+      hash = "sha256-ZDbPUFsBec3RkkwkE13hNpjSKuRWfpuyZP/wk5gWrOk=";
     };
     meta.homepage = "https://gitlab.com/gitlab-org/editor-extensions/gitlab.vim";
     meta.license = unfree;
@@ -6975,12 +6975,12 @@ final: prev: {
 
   go-nvim = buildVimPlugin {
     pname = "go.nvim";
-    version = "0.11-unstable-2026-11-19";
+    version = "0.11-unstable-2026-12-14";
     src = fetchFromGitHub {
       owner = "ray-x";
       repo = "go.nvim";
-      rev = "7be72a67e3850d9dae7fd46681c7c8d521e1d98c";
-      hash = "sha256-wJczCxJ8X/JVxw+IyBx8JF5fOZgZYoOMC4gm0mP1izc=";
+      rev = "660ae9370831211a813cf1bc6022966281ad61fc";
+      hash = "sha256-qL7e8f5O0BWcLZUfN9H9D3Uz2VsO2PKBjx+3P8SKRZ8=";
     };
     meta.homepage = "https://github.com/ray-x/go.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -7185,12 +7185,12 @@ final: prev: {
 
   gruvbox-material = buildVimPlugin {
     pname = "gruvbox-material";
-    version = "1.2.5-unstable-2026-04-15";
+    version = "1.2.5-unstable-2026-12-14";
     src = fetchFromGitHub {
       owner = "sainnhe";
       repo = "gruvbox-material";
-      rev = "11d779b26a9ab2b3db8c22c6ac9fb6e8ed4fea79";
-      hash = "sha256-gyBfUYgSngpQn8BhKISWqgEKSyq8DuRT4csQ7q7bXM4=";
+      rev = "831b471aa32642bbe0ee746bb972759176ef9383";
+      hash = "sha256-B+Xu0YZnwM8K/eQcuS8wn/g03fbt71SOf17H48Dw6kc=";
     };
     meta.homepage = "https://github.com/sainnhe/gruvbox-material/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -7269,12 +7269,12 @@ final: prev: {
 
   guh-nvim = buildVimPlugin {
     pname = "guh.nvim";
-    version = "0.0.1-unstable-2026-06-24";
+    version = "0.0.1-unstable-2026-11-15";
     src = fetchFromGitHub {
       owner = "justinmk";
       repo = "guh.nvim";
-      rev = "943779f7cdb0acee203985ad531fb53ff95d9c8e";
-      hash = "sha256-IfcrDH4B5J4aeV/Ff8mZ93nh3TNNoX/miZRWn6uMcu0=";
+      rev = "bb67084d8a22ecfe12406c7e9e29b99db382cd6d";
+      hash = "sha256-fb7zkG8ySt0z6/9K2neamaN6qjtrsL1ErgDcSrpvVRM=";
     };
     meta.homepage = "https://github.com/justinmk/guh.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -8125,12 +8125,12 @@ final: prev: {
 
   intellij-lsp-nvim = buildVimPlugin {
     pname = "intellij-lsp.nvim";
-    version = "0-unstable-2026-12-10";
+    version = "0-unstable-2026-12-14";
     src = fetchFromGitHub {
       owner = "jetbrains";
       repo = "intellij-lsp.nvim";
-      rev = "095fc241a2bd2345588066465fad129f117758c4";
-      hash = "sha256-+/+Kha0s/IAh4Z+NwS961H0lW5By9bpku03RmkwxnGU=";
+      rev = "a7b39d388b7b9de5f021545e8988ab0684043f84";
+      hash = "sha256-sY4GexOMYiMKfnlQfeyLquSipduQlqRpVgIGQ4r93Kg=";
     };
     meta.homepage = "https://github.com/jetbrains/intellij-lsp.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -8715,12 +8715,12 @@ final: prev: {
 
   langmapper-nvim = buildVimPlugin {
     pname = "langmapper.nvim";
-    version = "0-unstable-2026-11-15";
+    version = "0-unstable-2026-12-10";
     src = fetchFromGitHub {
       owner = "Wansmer";
       repo = "langmapper.nvim";
-      rev = "a7b3e66d1ed624c7ebda6b652993a37797830298";
-      hash = "sha256-OuDw3RgLl7ZTVu1tEKI8jcjkmMXvlhLCBcMn4IKWMis=";
+      rev = "e0192a3ba02900cb16fd0c6484475ce366155463";
+      hash = "sha256-of16N16J1GuE0fB4pacZYxxirPwsHI9XSwxndMoOEFQ=";
     };
     meta.homepage = "https://github.com/Wansmer/langmapper.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -9539,12 +9539,12 @@ final: prev: {
 
   lspsaga-nvim = buildVimPlugin {
     pname = "lspsaga.nvim";
-    version = "0-unstable-2026-12-08";
+    version = "0-unstable-2026-12-11";
     src = fetchFromGitHub {
       owner = "nvimdev";
       repo = "lspsaga.nvim";
-      rev = "4ebacf8139dea3e63ab8b047f60f7dd1a9a92623";
-      hash = "sha256-g6HFkca52JuG0JpGHaFul6z0ktXkqX7qzvY/8gHOVck=";
+      rev = "509a0f9ff1f9f976cdab2744393af4a265dca7d5";
+      hash = "sha256-aZH1Ry9jYRV8i7+Ba6yWe42xTTBkzpOFcvkHaExJ5hw=";
     };
     meta.homepage = "https://github.com/nvimdev/lspsaga.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -11304,12 +11304,12 @@ final: prev: {
 
   neoconf-nvim = buildVimPlugin {
     pname = "neoconf.nvim";
-    version = "1.4.0-unstable-2026-12-08";
+    version = "1.4.0-unstable-2026-12-14";
     src = fetchFromGitHub {
       owner = "folke";
       repo = "neoconf.nvim";
-      rev = "049d5311dd47388a0e4ea899ea36650cd3431a19";
-      hash = "sha256-G7Ft4oHZ3Kfaw2li9UUHWQ8PfF75ar+YaW/Vaya234k=";
+      rev = "3c2934bd924a18ed57f9a056d8e9196fa0dfefa4";
+      hash = "sha256-2Re9KnWQhQHJf2Fw0Sw6EFtS9k+kjrLhh7Mm1n0EKGw=";
     };
     meta.homepage = "https://github.com/folke/neoconf.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -11388,12 +11388,12 @@ final: prev: {
 
   neogit = buildVimPlugin {
     pname = "neogit";
-    version = "3.0.0-unstable-2026-12-08";
+    version = "3.0.0-unstable-2026-12-14";
     src = fetchFromGitHub {
       owner = "NeogitOrg";
       repo = "neogit";
-      rev = "0c367e58fd263505b97659343bbaa66abc0e6515";
-      hash = "sha256-cChGl68B+W4CJ0aF8bjIKnezW/IvosSB8YsIkRapFXY=";
+      rev = "d2e984a303db33cf8575201b6a96e29bf757bbcf";
+      hash = "sha256-z9dmwmuVDpskHAZ/sPlC/IxiWEbhWOYsUJZMzEfVbiE=";
     };
     meta.homepage = "https://github.com/NeogitOrg/neogit/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -12663,12 +12663,12 @@ final: prev: {
 
   nvim-bqf = buildVimPlugin {
     pname = "nvim-bqf";
-    version = "1.1.1-unstable-2026-12-06";
+    version = "1.1.1-unstable-2026-12-11";
     src = fetchFromGitHub {
       owner = "kevinhwang91";
       repo = "nvim-bqf";
-      rev = "7e04e5abf4312b767afb876522ab85622beaa0f8";
-      hash = "sha256-Jw4YAZKiaFl+0tMaLeL/dVh4tqefdC7/RFeyr6a4tO4=";
+      rev = "fe83fafb9ed0d2144285aa2586a2674ec340aef9";
+      hash = "sha256-xbMBjHruQshoZg1o+vmJfzGlRuLNzqpVDZJ36gD6BvU=";
     };
     meta.homepage = "https://github.com/kevinhwang91/nvim-bqf/";
     meta.license = getLicenseFromSpdxId "BSD-3-Clause";
@@ -12817,11 +12817,11 @@ final: prev: {
 
   nvim-dap = buildVimPlugin {
     pname = "nvim-dap";
-    version = "0.10.0-unstable-2026-09-11";
+    version = "0.10.0-unstable-2026-12-10";
     src = fetchgit {
       url = "https://codeberg.org/mfussenegger/nvim-dap/";
-      rev = "cfa2d58f4537aca6ca83e2de1a0d9f1491121264";
-      hash = "sha256-9T6EL8mZ1rddDXBNvkh68jQSKK1bhi73IvyD6v464x8=";
+      rev = "844fb68fb8716fb85e68e133668f4f195ac7aa5f";
+      hash = "sha256-Niy5bMAILa6TGH3uNyni7HGoiMdW4Zv4jdq5422R4i0=";
     };
     meta.homepage = "https://codeberg.org/mfussenegger/nvim-dap/";
     meta.license = unfree;
@@ -13136,12 +13136,12 @@ final: prev: {
 
   nvim-highlite = buildVimPlugin {
     pname = "nvim-highlite";
-    version = "4.22.0-unstable-2026-09-07";
+    version = "4.22.0-unstable-2026-12-11";
     src = fetchFromGitHub {
       owner = "Iron-E";
       repo = "nvim-highlite";
-      rev = "fc2965b4d32aa0a36a8511fe14a86c2ed4ae4b4a";
-      hash = "sha256-DmFjeSYTL0tpg0z1W+RpaXWg2TWKwVldQ8ntA9vaGYI=";
+      rev = "a02b14173941ef4ea4f12cbb6eebfef8555b7232";
+      hash = "sha256-FxuiEKbb4LMUcDSf4uAgvjiylfvbzMh5Ns9xsXCuirU=";
     };
     meta.homepage = "https://github.com/Iron-E/nvim-highlite/";
     meta.license = unfree;
@@ -13400,11 +13400,11 @@ final: prev: {
 
   nvim-lint = buildVimPlugin {
     pname = "nvim-lint";
-    version = "05-unstable-2026-11-19";
+    version = "05-unstable-2026-12-13";
     src = fetchgit {
       url = "https://codeberg.org/mfussenegger/nvim-lint/";
-      rev = "6bf29b9dbdad60b38b489b23309c22ba6d4c915a";
-      hash = "sha256-N8Db2DU0swrBdULCqTSrWX2mtiX8QFpzNwA5y28uh8Q=";
+      rev = "f6809e3dd663da341a8f9d48307fa43948a0f8e2";
+      hash = "sha256-W631XRzzZBMAraOp6E152ahFG6FqR2LQmc8b6HkC1w8=";
     };
     meta.homepage = "https://codeberg.org/mfussenegger/nvim-lint/";
     meta.license = unfree;
@@ -13539,12 +13539,12 @@ final: prev: {
 
   nvim-navbuddy = buildVimPlugin {
     pname = "nvim-navbuddy";
-    version = "0-unstable-2025-05-01";
+    version = "0-unstable-2026-12-13";
     src = fetchFromGitHub {
       owner = "SmiteshP";
       repo = "nvim-navbuddy";
-      rev = "a34786c77a528519f6b8a142db7609f6e387842d";
-      hash = "sha256-TLGvVuRg8ULrrytdJuypw5IYcYvz1nqn7nGFUeBXyyw=";
+      rev = "6ad04b7269d6f3f8f6c1aa044af39c23dc3ceaac";
+      hash = "sha256-snEWUeE2A2U36VrQghZKCulGIZ/RR7Fol5xppzlCnW4=";
     };
     meta.homepage = "https://github.com/SmiteshP/nvim-navbuddy/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -13959,12 +13959,12 @@ final: prev: {
 
   nvim-surround-wk = buildVimPlugin {
     pname = "nvim-surround-wk";
-    version = "1.1.0-unstable-2026-10-17";
+    version = "1.1.1-unstable-2026-12-13";
     src = fetchFromGitHub {
       owner = "gregorias";
       repo = "nvim-surround-wk";
-      rev = "415424c89df7931102e63833eb6eccffbb31db2d";
-      hash = "sha256-WKTWWeaigJ7nmtU+UgHkLY9aWrVzjrIZooPzUyqF650=";
+      rev = "f5758b5832d834e6dbfa8df3a9934aac7237076c";
+      hash = "sha256-qkETFQewTSE3DjwsKWjQirkJXt1l8utCe6Pr93gQEg8=";
     };
     meta.homepage = "https://github.com/gregorias/nvim-surround-wk/";
     meta.license = getLicenseFromSpdxId "GPL-3.0-only";
@@ -14057,12 +14057,12 @@ final: prev: {
 
   nvim-treesitter = buildVimPlugin {
     pname = "nvim-treesitter";
-    version = "0.10.0-unstable-2026-12-08";
+    version = "0.10.0-unstable-2026-12-12";
     src = fetchFromGitHub {
       owner = "nvim-treesitter";
       repo = "nvim-treesitter";
-      rev = "a7250f678e38943f12cd72c6d962ad564626c0aa";
-      hash = "sha256-8gh5e999a6qPcdVouqFAxrNJ8s8ItYZCV8Jz4lsQqko=";
+      rev = "194492ac65136f5ad94e1815624cc8c2c59851c1";
+      hash = "sha256-Rw3NbqtgvwuOHHBVzz7SvJDqjNGvSNUhtoWbUxCjf7Q=";
     };
     meta.homepage = "https://github.com/nvim-treesitter/nvim-treesitter/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -14141,12 +14141,12 @@ final: prev: {
 
   nvim-ts-autotag = buildVimPlugin {
     pname = "nvim-ts-autotag";
-    version = "0-unstable-2026-10-03";
+    version = "0-unstable-2026-12-13";
     src = fetchFromGitHub {
       owner = "windwp";
       repo = "nvim-ts-autotag";
-      rev = "d7220b55e16ed3c04e88086256def5d282429493";
-      hash = "sha256-L0A0at16v8SrylDAaRzUyU/H2vgd7zrT2WP+Ofgiv7s=";
+      rev = "dbecc3dacf47cfb6a68c444fc2243034986a61ee";
+      hash = "sha256-3u0NXsegCDprjSXQa8TKe68IEZ199prz6BMVp959rGY=";
     };
     meta.homepage = "https://github.com/windwp/nvim-ts-autotag/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -14799,12 +14799,12 @@ final: prev: {
 
   overseer-nvim = buildVimPlugin {
     pname = "overseer.nvim";
-    version = "2.1.0-unstable-2026-12-09";
+    version = "2.1.0-unstable-2026-12-13";
     src = fetchFromGitHub {
       owner = "stevearc";
       repo = "overseer.nvim";
-      rev = "0c2e3e4d78ef2a816a994389146ffcdeebb8938c";
-      hash = "sha256-lUxuVztCRH5EIeMOwNJG//qoVq5ZrlbtCLsIiL3xbA0=";
+      rev = "7ce566643eab52317c8444ccb99e812da0f85b20";
+      hash = "sha256-kqMnPylUY8NqJ0mKG2dkBYmwg1nx9k+golVbBoP+vns=";
       fetchSubmodules = true;
     };
     meta.homepage = "https://github.com/stevearc/overseer.nvim/";
@@ -16397,12 +16397,12 @@ final: prev: {
 
   sidekick-nvim = buildVimPlugin {
     pname = "sidekick.nvim";
-    version = "2.3.0-unstable-2026-12-08";
+    version = "2.3.0-unstable-2026-12-13";
     src = fetchFromGitHub {
       owner = "folke";
       repo = "sidekick.nvim";
-      rev = "eceeccc458b7ffc5fb90da431cfd8d7fa49e56e1";
-      hash = "sha256-PCkOjb6aEcCFE2Ty7m34Lj8oLr4tSKlY4ll6rMwBEWc=";
+      rev = "e22f2d19e06440123ef03060952eae1b9a3e66d5";
+      hash = "sha256-D18hTpmidAqqXIHzenazajIUQbmlcX/FxwKW/gi+/r8=";
     };
     meta.homepage = "https://github.com/folke/sidekick.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -16691,12 +16691,12 @@ final: prev: {
 
   sonokai = buildVimPlugin {
     pname = "sonokai";
-    version = "0.3.3-unstable-2026-01-21";
+    version = "0.3.3-unstable-2026-12-14";
     src = fetchFromGitHub {
       owner = "sainnhe";
       repo = "sonokai";
-      rev = "b023c5280b16fe2366f5e779d8d2756b3e5ee9c3";
-      hash = "sha256-dNOL6aUro8SlhbMWPFY9tIF4C1HYNJo70f9zX3ajbPc=";
+      rev = "87b181cdf2041bf996d74eb392307bd1b631cdbf";
+      hash = "sha256-5BhEuOBGFWkgo8SJDx9tYIAO6pogAOqygMQ7yJVWtm8=";
     };
     meta.homepage = "https://github.com/sainnhe/sonokai/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -18236,12 +18236,12 @@ final: prev: {
 
   tiny-cmdline-nvim = buildVimPlugin {
     pname = "tiny-cmdline.nvim";
-    version = "0-unstable-2026-11-24";
+    version = "0-unstable-2026-12-11";
     src = fetchFromGitHub {
       owner = "rachartier";
       repo = "tiny-cmdline.nvim";
-      rev = "b6bb66ee46421b7965cbc961c9fae89310a87bd1";
-      hash = "sha256-rpg6XBXe5YaoluqRQGFMCHB2Rlb7s3FvB8M5JJPc7/g=";
+      rev = "497b21f5482a6ec6c2acb4b7b8c5258b94b343e2";
+      hash = "sha256-+eFog05VmU8YgjelZ38DrDJRy0IhRVOJsMoWCm8bva8=";
     };
     meta.homepage = "https://github.com/rachartier/tiny-cmdline.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -18292,12 +18292,12 @@ final: prev: {
 
   tiny-inline-diagnostic-nvim = buildVimPlugin {
     pname = "tiny-inline-diagnostic.nvim";
-    version = "0-unstable-2026-11-25";
+    version = "0-unstable-2026-12-10";
     src = fetchFromGitHub {
       owner = "rachartier";
       repo = "tiny-inline-diagnostic.nvim";
-      rev = "6e8ced487784ddc1e2dabf58a379b3d84b333b16";
-      hash = "sha256-c1EMkGk5jYh6WHhkzzm9w3Ebh4EEE4YxjZNDF9TxdJg=";
+      rev = "02804864ff560cf99be11ba4e5a0a7ef62f8593b";
+      hash = "sha256-6j29IJ7MtqCzz56ZKSB30js9fcfOZGBDN0MBEqYOpiU=";
     };
     meta.homepage = "https://github.com/rachartier/tiny-inline-diagnostic.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -18348,12 +18348,12 @@ final: prev: {
 
   tmux-nvim = buildVimPlugin {
     pname = "tmux.nvim";
-    version = "0-unstable-2026-12-01";
+    version = "0-unstable-2026-12-14";
     src = fetchFromGitHub {
       owner = "aserowy";
       repo = "tmux.nvim";
-      rev = "ee875d76f2c06fa36ace1d0bc5fba470ccad80a0";
-      hash = "sha256-+vlLyRY/Sjx0wxBG86YaH+msiVuXLDDO9WSkjWgPKr4=";
+      rev = "2c67b5a113457b019c9f7a9383d1b9fb004d9c88";
+      hash = "sha256-5FGQ9EfV/bqC06BO44x8i0ETxC/mmJOzf+g74IHcUm4=";
     };
     meta.homepage = "https://github.com/aserowy/tmux.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -18447,12 +18447,12 @@ final: prev: {
 
   tokyonight-nvim = buildVimPlugin {
     pname = "tokyonight.nvim";
-    version = "4.14.1-unstable-2026-11-29";
+    version = "4.14.1-unstable-2026-12-13";
     src = fetchFromGitHub {
       owner = "folke";
       repo = "tokyonight.nvim";
-      rev = "d8e9ca64c0b8e574051f14bf1486ecd12b81de89";
-      hash = "sha256-St4visVKXjDxXBapCa8c+TomBbQps4EtkO3mDTyBUK0=";
+      rev = "d22bc9dfa46761758f9e6a92cec6b490a78f49f8";
+      hash = "sha256-j8z5XEsnK8sGxwcMylE2VTs1dsX2N6BsI3z9Xsr1Z5w=";
     };
     meta.homepage = "https://github.com/folke/tokyonight.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -18560,12 +18560,12 @@ final: prev: {
 
   treewalker-nvim = buildVimPlugin {
     pname = "treewalker.nvim";
-    version = "0-unstable-2026-11-25";
+    version = "0-unstable-2026-12-12";
     src = fetchFromGitHub {
       owner = "aaronik";
       repo = "treewalker.nvim";
-      rev = "ed8c5ec9a8bb04f761b41cf4a88ac6606d5153cc";
-      hash = "sha256-hYORuDiROUNdSdEQQvFAa/dtlnXsU2EuaXONzebsm4Y=";
+      rev = "627bbb3d6720ee18b7c9f2211a78a6963e5cdaf5";
+      hash = "sha256-enohzuzZRHMusDKdPjtUMQzuGP2+n8dAbyLT2kKXtF4=";
     };
     meta.homepage = "https://github.com/aaronik/treewalker.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -19164,12 +19164,12 @@ final: prev: {
 
   vifm-vim = buildVimPlugin {
     pname = "vifm.vim";
-    version = "0.14-unstable-2026-12-01";
+    version = "0.14-unstable-2026-12-12";
     src = fetchFromGitHub {
       owner = "vifm";
       repo = "vifm.vim";
-      rev = "0ed319b6b9ae360417eb057f3d3fa23dbd23a523";
-      hash = "sha256-Sal3501newe9PcuoMqo0XoRfpQzUeaO8Bf6YenPmNoA=";
+      rev = "c5be648e25aea46a3f8869840e6d2a83bcff3954";
+      hash = "sha256-AnBzNvaDVt9C5s4FHssSt9j8hCnr5xzCx1+hIqRjQH0=";
     };
     meta.homepage = "https://github.com/vifm/vifm.vim/";
     meta.license = unfree;
@@ -19178,12 +19178,12 @@ final: prev: {
 
   vim-CtrlXA = buildVimPlugin {
     pname = "vim-CtrlXA";
-    version = "1.13-unstable-2026-11-16";
+    version = "1.13-unstable-2026-12-10";
     src = fetchFromGitHub {
       owner = "Konfekt";
       repo = "vim-CtrlXA";
-      rev = "00b12ffacb196390709dd247074fc4e0cbb0ace3";
-      hash = "sha256-jRTvEOnayTUXPnirX1vhkPYRn++ZcY1Mv8Qx0MPPZZc=";
+      rev = "f093257b440eea4fc0664d05bde626a5ff79c046";
+      hash = "sha256-fD9qYsqbriIEy2gczpKXiD4q5M3W30QoDOH5LEqWoBM=";
     };
     meta.homepage = "https://github.com/Konfekt/vim-CtrlXA/";
     meta.license = unfree;
@@ -21474,12 +21474,12 @@ final: prev: {
 
   vim-go = buildVimPlugin {
     pname = "vim-go";
-    version = "1.29-unstable-2026-08-23";
+    version = "1.29-unstable-2026-12-13";
     src = fetchFromGitHub {
       owner = "fatih";
       repo = "vim-go";
-      rev = "47694979496d4bf2e90ce75d95f1dec3f41cbefb";
-      hash = "sha256-AYeQpADkdGbTNGhzmxquttD+s15yHENVUKfNKgzX1vM=";
+      rev = "dc62233ac674b6982ad7f9c5f04871918afd51fc";
+      hash = "sha256-ZMzSDNXe5fgrMRwulYsncaRPIWDsasR8KZD5A7mU6+Y=";
     };
     meta.homepage = "https://github.com/fatih/vim-go/";
     meta.license = unfree;
@@ -21516,11 +21516,11 @@ final: prev: {
 
   vim-graphql = buildVimPlugin {
     pname = "vim-graphql";
-    version = "1.6-unstable-2026-11-04";
+    version = "1.6-unstable-2026-12-12";
     src = fetchFromGitHub {
       owner = "jparise";
       repo = "vim-graphql";
-      rev = "089869ea082c05b74fdc945fc726aa7eddd205a0";
+      rev = "b0b0b71f15f5b043825716793fbc0baa21507a2d";
       hash = "sha256-hN+YE6PQnApdK5dKERJBVpKepicYIgsfY5mpZiiOcfE=";
     };
     meta.homepage = "https://github.com/jparise/vim-graphql/";
@@ -22568,12 +22568,12 @@ final: prev: {
 
   vim-lsp-settings = buildVimPlugin {
     pname = "vim-lsp-settings";
-    version = "0.0.1-unstable-2026-11-23";
+    version = "0.0.1-unstable-2026-12-11";
     src = fetchFromGitHub {
       owner = "mattn";
       repo = "vim-lsp-settings";
-      rev = "12c4f278d870006fc71b3e388120aa79be9973a0";
-      hash = "sha256-ted0X+XG8T5bM37wxMujyuseK4ZTCsl3XEkQmf1mouo=";
+      rev = "ed332e0fcf5ccd4bc19cae133bc268cbe4125b73";
+      hash = "sha256-gPBredHQ2AEXOji/oJevefc1ncCXoE0gm1FT3LTvn+M=";
     };
     meta.homepage = "https://github.com/mattn/vim-lsp-settings/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -25310,12 +25310,12 @@ final: prev: {
 
   vim-wordmotion = buildVimPlugin {
     pname = "vim-wordmotion";
-    version = "0-unstable-2026-11-08";
+    version = "0-unstable-2026-12-10";
     src = fetchFromGitHub {
       owner = "chaoren";
       repo = "vim-wordmotion";
-      rev = "8e7f88d724f333b695d945139b3327d82d5d76be";
-      hash = "sha256-8vHivXWQTC9lF+CBPVpDnMQG4TZZqjsOn7PXX0Bb92U=";
+      rev = "df77e7286f24155d62e10f45273a646e735af284";
+      hash = "sha256-Y9+VbzdB5ZSBxntC754ILihO9o9paLOC+tQnqof2LJQ=";
     };
     meta.homepage = "https://github.com/chaoren/vim-wordmotion/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -26277,12 +26277,12 @@ final: prev: {
 
   yats-vim = buildVimPlugin {
     pname = "yats.vim";
-    version = "0-unstable-2026-11-19";
+    version = "0-unstable-2026-12-13";
     src = fetchFromGitHub {
       owner = "HerringtonDarkholme";
       repo = "yats.vim";
-      rev = "42798584885e5d1a02bf58b75c4bbdefd23be9e4";
-      hash = "sha256-JjdDVOSYURXJcKfbb3r//08tyN+1Iqe2bu3eT9eGNbM=";
+      rev = "f526a7f612c6311f4d31f30e899761302f0f7e3d";
+      hash = "sha256-VGpLAN+AqTo3VpedFg9+dcYS/nsnVRC+sUv6YRElaQE=";
       fetchSubmodules = true;
     };
     meta.homepage = "https://github.com/HerringtonDarkholme/yats.vim/";
@@ -26461,11 +26461,11 @@ final: prev: {
 
   zig-vim = buildVimPlugin {
     pname = "zig.vim";
-    version = "0-unstable-2026-12-08";
+    version = "0-unstable-2026-12-12";
     src = fetchgit {
       url = "https://codeberg.org/ziglang/zig.vim/";
-      rev = "9bebff807feeb8a8ec241c011d7870f02be77ae2";
-      hash = "sha256-njKUmhiwa1gJPA0caeDEFZhhPyR45nYOEU7gm0p1KHc=";
+      rev = "1a7203c9986c56a6e872b74569780181f6e5e2e8";
+      hash = "sha256-xO7uVfBoUWulCf9TuYWYiDMCkwoB4FXnlqayVqRL1Zs=";
     };
     meta.homepage = "https://codeberg.org/ziglang/zig.vim/";
     meta.license = unfree;
