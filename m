From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] vimPlugins: update on 2026-12-17
Date: Thu, 17 Dec 2026 10:39:46 +0000
Message-ID: <603633.patch.0cbdebebfbe9@nixpkgs.nixlore.dev>
In-Reply-To: <603633@nixpkgs.nixlore.dev>
References: <603633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603633/commits/0cbdebebfbe9cc721eb1e531df6a7b192f53c9fe
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/generated.nix         | 82 +++++++++----------
 1 file changed, 41 insertions(+), 41 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 4ed64ba7c084..e37826c97c3d 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -461,12 +461,12 @@ final: prev: {
 
   SchemaStore-nvim = buildVimPlugin {
     pname = "SchemaStore.nvim";
-    version = "0-unstable-2026-12-13";
+    version = "0-unstable-2026-12-16";
     src = fetchFromGitHub {
       owner = "b0o";
       repo = "SchemaStore.nvim";
-      rev = "fedd44cc5302fb574bee8342e076df752d3873e8";
-      hash = "sha256-vHfoxRHXGYcspPiG6gTa/U1Q8lAmshgHYNthzg/Gc5k=";
+      rev = "0cb3bd8fb50772b568e1bb175e893ebf77571876";
+      hash = "sha256-DrWJxxE69WlrzcbAAslM0jzCTzF6H6L4G36hFeuCGW8=";
     };
     meta.homepage = "https://github.com/b0o/SchemaStore.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -883,11 +883,11 @@ final: prev: {
 
   ale = buildVimPlugin {
     pname = "ale";
-    version = "4.0.0-unstable-2026-10-20";
+    version = "4.0.0-unstable-2026-12-14";
     src = fetchFromGitHub {
       owner = "dense-analysis";
       repo = "ale";
-      rev = "422c0e8ef42e2315a5b58dc281fccc59b816c37a";
+      rev = "c24fae30534c18d5e062a2ab56306c633cba09d2";
       hash = "sha256-dRH3QsEY73D5A8Q6ua7T1WBnRUkeKoWvx87gaR43ajM=";
     };
     meta.homepage = "https://github.com/dense-analysis/ale/";
@@ -6893,11 +6893,11 @@ final: prev: {
 
   gitlab-vim = buildVimPlugin {
     pname = "gitlab.vim";
-    version = "1.1.0-unstable-2026-12-11";
+    version = "1.1.0-unstable-2026-12-16";
     src = fetchgit {
       url = "https://gitlab.com/gitlab-org/editor-extensions/gitlab.vim";
-      rev = "23eebe2bb9fc3c092f4b7fd79fbc925dce3ca91d";
-      hash = "sha256-ZDbPUFsBec3RkkwkE13hNpjSKuRWfpuyZP/wk5gWrOk=";
+      rev = "be9d6393b232a81af60ec4190eaee2fda62cd306";
+      hash = "sha256-Y5Kb4HJIbG7qxnExiFTAuZPxjzszp0oW+8PC7OA9WC8=";
     };
     meta.homepage = "https://gitlab.com/gitlab-org/editor-extensions/gitlab.vim";
     meta.license = unfree;
@@ -6989,12 +6989,12 @@ final: prev: {
 
   go-nvim = buildVimPlugin {
     pname = "go.nvim";
-    version = "0.11-unstable-2026-12-14";
+    version = "0.11-unstable-2026-12-15";
     src = fetchFromGitHub {
       owner = "ray-x";
       repo = "go.nvim";
-      rev = "660ae9370831211a813cf1bc6022966281ad61fc";
-      hash = "sha256-qL7e8f5O0BWcLZUfN9H9D3Uz2VsO2PKBjx+3P8SKRZ8=";
+      rev = "850dca8456b6ed3d4e1b87a6fcb0e838ebddedf7";
+      hash = "sha256-upkwulDEid8NfifQ/Y5yJZlNrohzOCx/CMLx+rmJaZw=";
     };
     meta.homepage = "https://github.com/ray-x/go.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -8139,12 +8139,12 @@ final: prev: {
 
   intellij-lsp-nvim = buildVimPlugin {
     pname = "intellij-lsp.nvim";
-    version = "0-unstable-2026-12-14";
+    version = "0-unstable-2026-12-15";
     src = fetchFromGitHub {
       owner = "jetbrains";
       repo = "intellij-lsp.nvim";
-      rev = "a7b39d388b7b9de5f021545e8988ab0684043f84";
-      hash = "sha256-sY4GexOMYiMKfnlQfeyLquSipduQlqRpVgIGQ4r93Kg=";
+      rev = "4b10f7a9e2f81476dcd3af05bd5a06334eee0497";
+      hash = "sha256-1cjZEeA7oKRH2ftRk17GWC2zex64e4wXvHFOCBkuzao=";
     };
     meta.homepage = "https://github.com/jetbrains/intellij-lsp.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -8883,11 +8883,11 @@ final: prev: {
 
   leap-nvim = buildVimPlugin {
     pname = "leap.nvim";
-    version = "0-unstable-2026-11-27";
+    version = "0-unstable-2026-12-17";
     src = fetchgit {
       url = "https://codeberg.org/andyg/leap.nvim/";
-      rev = "2f71549c519d8c047b3e3fd3c42261a6981998bc";
-      hash = "sha256-kkOMaKIknpimBn2h/OI6WBbaw0xgy1t8FY+MN6d1BXY=";
+      rev = "dbf9da73d1c70716a674fe3aafd1afa51a11bd23";
+      hash = "sha256-wH/3ocpwX600TZHwXcjKirKgR0cxhhGSl0159rpSdb0=";
     };
     meta.homepage = "https://codeberg.org/andyg/leap.nvim/";
     meta.license = unfree;
@@ -11318,12 +11318,12 @@ final: prev: {
 
   neoconf-nvim = buildVimPlugin {
     pname = "neoconf.nvim";
-    version = "1.4.0-unstable-2026-12-14";
+    version = "1.4.0-unstable-2026-12-15";
     src = fetchFromGitHub {
       owner = "folke";
       repo = "neoconf.nvim";
-      rev = "3c2934bd924a18ed57f9a056d8e9196fa0dfefa4";
-      hash = "sha256-2Re9KnWQhQHJf2Fw0Sw6EFtS9k+kjrLhh7Mm1n0EKGw=";
+      rev = "662140696eae75116683da40103a387178b3a7dc";
+      hash = "sha256-L3ycHBfJaV6uwK6tTDUKD06LyB9aYayopaNZEu4/W+s=";
     };
     meta.homepage = "https://github.com/folke/neoconf.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -14099,12 +14099,12 @@ final: prev: {
 
   nvim-treesitter-context = buildVimPlugin {
     pname = "nvim-treesitter-context";
-    version = "1.0.0-unstable-2026-11-30";
+    version = "1.0.0-unstable-2026-12-16";
     src = fetchFromGitHub {
       owner = "nvim-treesitter";
       repo = "nvim-treesitter-context";
-      rev = "67f432e59ebddc2a65535b81750cb68e73d11e01";
-      hash = "sha256-lIBgWHmtrwKVXFoMhRPPGU4msaiPg4BhKlfGMkftueM=";
+      rev = "020b45f4e7ae427bbd1f2379079c13b34319fd3b";
+      hash = "sha256-7+P9KK6NX8E1q7Mmn89no1nL2yW7a7BiR9bV+g/P2bk=";
     };
     meta.homepage = "https://github.com/nvim-treesitter/nvim-treesitter-context/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -15697,12 +15697,12 @@ final: prev: {
 
   rainbow_csv = buildVimPlugin {
     pname = "rainbow_csv";
-    version = "4.3.0-unstable-2026-11-30";
+    version = "4.3.0-unstable-2026-12-17";
     src = fetchFromGitHub {
       owner = "mechatroner";
       repo = "rainbow_csv";
-      rev = "074c7eef98d29c300e08faf206105870d5b7f04b";
-      hash = "sha256-t4U4bi8dhYjEDUpJBf56JOKgGddCV74rZ6sMrqu3GW0=";
+      rev = "e6da045cd9e6b672a368750134d7f579f389e25f";
+      hash = "sha256-lw1tdDUYmPn0kRYv/IibKNVcxDzfJsmrM1nF7GWUa/o=";
     };
     meta.homepage = "https://github.com/mechatroner/rainbow_csv/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -18264,12 +18264,12 @@ final: prev: {
 
   tiny-cmdline-nvim = buildVimPlugin {
     pname = "tiny-cmdline.nvim";
-    version = "0-unstable-2026-12-11";
+    version = "0-unstable-2026-12-16";
     src = fetchFromGitHub {
       owner = "rachartier";
       repo = "tiny-cmdline.nvim";
-      rev = "497b21f5482a6ec6c2acb4b7b8c5258b94b343e2";
-      hash = "sha256-+eFog05VmU8YgjelZ38DrDJRy0IhRVOJsMoWCm8bva8=";
+      rev = "7f5696b0478c1643db4a401fa78ccefb153645cd";
+      hash = "sha256-YuWyIsng+MTTYJL68D7YcEpgi7BEwQ8ZguyiVV60Jjc=";
     };
     meta.homepage = "https://github.com/rachartier/tiny-cmdline.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -18475,12 +18475,12 @@ final: prev: {
 
   tokyonight-nvim = buildVimPlugin {
     pname = "tokyonight.nvim";
-    version = "4.14.1-unstable-2026-12-13";
+    version = "4.14.1-unstable-2026-12-16";
     src = fetchFromGitHub {
       owner = "folke";
       repo = "tokyonight.nvim";
-      rev = "d22bc9dfa46761758f9e6a92cec6b490a78f49f8";
-      hash = "sha256-j8z5XEsnK8sGxwcMylE2VTs1dsX2N6BsI3z9Xsr1Z5w=";
+      rev = "590951094a8f0b422b17c45788500fd719de86aa";
+      hash = "sha256-3ElLJIfDoV+/OwG+d/KGFOEiY2AfPm5X/7Rm3TwadUM=";
     };
     meta.homepage = "https://github.com/folke/tokyonight.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -20620,12 +20620,12 @@ final: prev: {
 
   vim-dadbod-ui = buildVimPlugin {
     pname = "vim-dadbod-ui";
-    version = "0-unstable-2026-12-01";
+    version = "0-unstable-2026-12-17";
     src = fetchFromGitHub {
       owner = "kristijanhusak";
       repo = "vim-dadbod-ui";
-      rev = "0295f0360f9f6eace055a4897e1b288ac1a6722d";
-      hash = "sha256-givvTCRv/t5dn+ZihmnQMgxC6pgzN5zbaKhnDxt/cyE=";
+      rev = "1edcd6540ef1b248909734d48db05ed902666d93";
+      hash = "sha256-zJVcnaqBmLMDZKoV2Dx4SAM4+NSgR+l+oXbOnh4HH+Y=";
     };
     meta.homepage = "https://github.com/kristijanhusak/vim-dadbod-ui/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -26221,12 +26221,12 @@ final: prev: {
 
   y9nika-nvim = buildVimPlugin {
     pname = "y9nika.nvim";
-    version = "0-unstable-2026-10-22";
+    version = "0-unstable-2026-12-14";
     src = fetchFromGitHub {
       owner = "y9san9";
       repo = "y9nika.nvim";
-      rev = "99e259de7b37bad4f60c36527adb840e876b43fa";
-      hash = "sha256-hGUiTHJOWiy+EiBhWkSDUpVhKIgCmTiEcufL9lFGNMc=";
+      rev = "2afd28fdbab112187b4a33814c9772257c3cf04f";
+      hash = "sha256-GWax2mJdQDo3fJj6SYH0rZEzGnXX7Su3UBJkXOFsbJA=";
     };
     meta.homepage = "https://github.com/y9san9/y9nika.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -26530,12 +26530,12 @@ final: prev: {
 
   zotcite = buildVimPlugin {
     pname = "zotcite";
-    version = "0.7-unstable-2026-12-06";
+    version = "0.7-unstable-2026-12-15";
     src = fetchFromGitHub {
       owner = "jalvesaq";
       repo = "zotcite";
-      rev = "25ccac0c1c920f120150f46daf717be2736349a5";
-      hash = "sha256-VSCQLXDaYhXqCD75Fssytc5oi91vEv/adBFuJPTbzjc=";
+      rev = "f150711933d00181160ffd2993157e3742658721";
+      hash = "sha256-GGTdu0Uz9TrUMAkzkjk+ATBxx8+V/bi5I8WcV3OW4nM=";
     };
     meta.homepage = "https://github.com/jalvesaq/zotcite/";
     meta.license = getLicenseFromSpdxId "GPL-3.0-only";
