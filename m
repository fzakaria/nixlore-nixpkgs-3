From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] vimPlugins: update on 2026-12-28
Date: Mon, 28 Dec 2026 11:33:16 +0000
Message-ID: <608427.patch.370be6c42d61@nixpkgs.nixlore.dev>
In-Reply-To: <608427@nixpkgs.nixlore.dev>
References: <608427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608427/commits/370be6c42d619b1cd59bbf94e0bf2b68051f88a7
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/generated.nix         | 216 +++++++++---------
 1 file changed, 108 insertions(+), 108 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 047f360cc481..dc00c2862b06 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -334,12 +334,12 @@ final: prev: {
 
   NrrwRgn = buildVimPlugin {
     pname = "NrrwRgn";
-    version = "0.34-unstable-2026-05-24";
+    version = "0.34-unstable-2026-12-27";
     src = fetchFromGitHub {
       owner = "chrisbra";
       repo = "NrrwRgn";
-      rev = "e6f29bd507903b587229c544d3e1eba3cc0f0a13";
-      hash = "sha256-Bc21IfVV5YpHMgXaCybOkwAy73pPjqjc1qaZi/SAFjo=";
+      rev = "aa7b5d734d02c3bee2cf1b569cf089ac0b846be6";
+      hash = "sha256-bcw8sDuL8VECQTfkz/lgBLuRGDdJ6fknMAFCGSMUzVc=";
     };
     meta.homepage = "https://github.com/chrisbra/NrrwRgn/";
     meta.license = unfree;
@@ -461,12 +461,12 @@ final: prev: {
 
   SchemaStore-nvim = buildVimPlugin {
     pname = "SchemaStore.nvim";
-    version = "0-unstable-2026-12-23";
+    version = "0-unstable-2026-12-27";
     src = fetchFromGitHub {
       owner = "b0o";
       repo = "SchemaStore.nvim";
-      rev = "dc1d4442c946edaec7ddc2b17993360d4dd18f9f";
-      hash = "sha256-xkcGIdlb9jLilE0fo5OJeuvlEl4itOaGN2nmd6ZqObY=";
+      rev = "c0d0c784f2be152608edd9ce14d0a5142f0f2891";
+      hash = "sha256-NbGH/Yda3LPrcsjuH+FvAWxjaAV6jLQENeGZjtwVpZE=";
     };
     meta.homepage = "https://github.com/b0o/SchemaStore.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -883,12 +883,12 @@ final: prev: {
 
   ale = buildVimPlugin {
     pname = "ale";
-    version = "4.0.0-unstable-2026-12-23";
+    version = "4.0.0-unstable-2026-12-27";
     src = fetchFromGitHub {
       owner = "dense-analysis";
       repo = "ale";
-      rev = "668b93087e03b6dcaacde41dc7dde48f3f66d4a7";
-      hash = "sha256-fLJtvZIWnOeywTLYqM/gkWlIFNgBONUDgbiAZD+dfmU=";
+      rev = "d3ad3deb26077d83c2c0d2c0375f70ba5bf71ce1";
+      hash = "sha256-ri74eGhK09/ZyM4L9dfqH6TDXlQ7sTnGAZJgibEWpGg=";
     };
     meta.homepage = "https://github.com/dense-analysis/ale/";
     meta.license = getLicenseFromSpdxId "BSD-2-Clause";
@@ -1513,12 +1513,12 @@ final: prev: {
 
   aw-watcher-vim = buildVimPlugin {
     pname = "aw-watcher-vim";
-    version = "0-unstable-2026-12-06";
+    version = "0-unstable-2026-12-26";
     src = fetchFromGitHub {
       owner = "ActivityWatch";
       repo = "aw-watcher-vim";
-      rev = "e4dd8a333fc17e5f6971bc8510daf4e2fcc1e2dc";
-      hash = "sha256-QpIpylRN5VlQzevNib5xx5oMolBW+g5TKYo4BQXtOd4=";
+      rev = "1f973fa9217fe9e58303c0a59a2798ef4fcafd8d";
+      hash = "sha256-dFbrdeJEs6eXo+grr0oi/JfkgN9tLhl42mJ5ZCIfNI8=";
     };
     meta.homepage = "https://github.com/ActivityWatch/aw-watcher-vim/";
     meta.license = unfree;
@@ -1667,12 +1667,12 @@ final: prev: {
 
   base46 = buildVimPlugin {
     pname = "base46";
-    version = "0-unstable-2026-10-24";
+    version = "0-unstable-2026-12-27";
     src = fetchFromGitHub {
       owner = "nvchad";
       repo = "base46";
-      rev = "d870ec89a7b2f28c4accce515f97b7bcc5b9d200";
-      hash = "sha256-mpOjOSGgatuVsoUg4nXVMsZ8cP4YqU5UmuxBsb9k+rE=";
+      rev = "97b5c1ad2e4d1d41b7bd0fa95aa10e73e5a13237";
+      hash = "sha256-hpGUdBeSaJc1XPVCfLJicEiI8tSmSDvl2+NRZ4lCFaM=";
     };
     meta.homepage = "https://github.com/nvchad/base46/";
     meta.license = unfree;
@@ -2716,12 +2716,12 @@ final: prev: {
 
   cmake-tools-nvim = buildVimPlugin {
     pname = "cmake-tools.nvim";
-    version = "0-unstable-2026-12-22";
+    version = "0-unstable-2026-12-24";
     src = fetchFromGitHub {
       owner = "Civitasv";
       repo = "cmake-tools.nvim";
-      rev = "12fd1e16df3c62841367d2b7bf9601ab7e59d79d";
-      hash = "sha256-Wk7xOXHuVUtGwJnYrcwPREoKkil+XMzsB+FCJnf7xCI=";
+      rev = "56338e1e2c58b4a94db969251cab4963d3fc241a";
+      hash = "sha256-j6tpni4rrvEaVoil77BvrziG+Ero14ssrMRdCYMAKwY=";
     };
     meta.homepage = "https://github.com/Civitasv/cmake-tools.nvim/";
     meta.license = getLicenseFromSpdxId "GPL-3.0-only";
@@ -4396,12 +4396,12 @@ final: prev: {
 
   csv-vim = buildVimPlugin {
     pname = "csv.vim";
-    version = "0-unstable-2026-12-17";
+    version = "0-unstable-2026-12-27";
     src = fetchFromGitHub {
       owner = "chrisbra";
       repo = "csv.vim";
-      rev = "0b3f82afd99979301acfc7a8dc8eeeff54dedf18";
-      hash = "sha256-zMlWmEhCqqk/xzg4iWk81EYh0YKcErANgrIXQpD1v/A=";
+      rev = "012e33943aa5a1355ead40b717bcd2c003b554ce";
+      hash = "sha256-adXxg8LENGOl7AhdG63uX9Ss0+DWzLP65npdqeSFrIQ=";
     };
     meta.homepage = "https://github.com/chrisbra/csv.vim/";
     meta.license = getLicenseFromSpdxId "Vim";
@@ -4522,12 +4522,12 @@ final: prev: {
 
   d2-vim = buildVimPlugin {
     pname = "d2-vim";
-    version = "0-unstable-2026-12-20";
+    version = "0-unstable-2026-12-27";
     src = fetchFromGitHub {
       owner = "d2lang";
       repo = "d2-vim";
-      rev = "61c77605c20065c2b6fbd4021a55f9d8b326aee4";
-      hash = "sha256-NnDeI4NdecsdTCFpWkwcBRKiAs32oMg1jUnZINaT3cA=";
+      rev = "a780daceb786dc4059613fa3d3aad1f8ca896ffc";
+      hash = "sha256-kXaL5b/h9bzV5ncH+v+U3KTzYo2kpKjDFscGXuLFaJU=";
     };
     meta.homepage = "https://github.com/d2lang/d2-vim/";
     meta.license = getLicenseFromSpdxId "BSD-3-Clause";
@@ -4634,12 +4634,12 @@ final: prev: {
 
   dashboard-nvim = buildVimPlugin {
     pname = "dashboard-nvim";
-    version = "0-unstable-2026-04-17";
+    version = "0-unstable-2026-12-27";
     src = fetchFromGitHub {
       owner = "nvimdev";
       repo = "dashboard-nvim";
-      rev = "f787e3462c2ee2b6117b17c1aa4ddf66cb6f57fe";
-      hash = "sha256-fzk/ThE6F0ssfeXTuVyO6KiMQSZz7YLxXwB4lbDz3CA=";
+      rev = "fdc977ef53297ace518481dddb6e3eb7e25d84d3";
+      hash = "sha256-svJeaY19fSvxXOpY9vbWnDL5liAd+FnFuzkVzA9U1j0=";
     };
     meta.homepage = "https://github.com/nvimdev/dashboard-nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -5799,12 +5799,12 @@ final: prev: {
 
   emmet-vim = buildVimPlugin {
     pname = "emmet-vim";
-    version = "0-unstable-2026-03-24";
+    version = "0-unstable-2026-12-27";
     src = fetchFromGitHub {
       owner = "mattn";
       repo = "emmet-vim";
-      rev = "92ef2f74f4093edc99db5e9e4cf7e40116a85bd6";
-      hash = "sha256-57B35TxqzWvultlw5RVngdUA5xMXaY/1zjvtZfiwdhg=";
+      rev = "105d9e6040e67d5d55f8d7b23a157a0bbec2efa1";
+      hash = "sha256-VXrsXJg8FAVJNSyKFIq/8Z+A2+dI5+shZpnvdpmws2k=";
       fetchSubmodules = true;
     };
     meta.homepage = "https://github.com/mattn/emmet-vim/";
@@ -5828,12 +5828,12 @@ final: prev: {
 
   endec-nvim = buildVimPlugin {
     pname = "endec.nvim";
-    version = "0-unstable-2025-04-07";
+    version = "0-unstable-2026-12-27";
     src = fetchFromGitHub {
       owner = "ovk";
       repo = "endec.nvim";
-      rev = "3765f250064040725fa637e9a308253e1421b1fd";
-      hash = "sha256-5Z/1idVQiD8K+swsr9k3NrrgXxUIs5o7v/Cep/zZDiE=";
+      rev = "69b814451af93bc693705500d0c12e2c750190e7";
+      hash = "sha256-CaIkuU75L68Uah6+cHL6zMEkmgh5nLm+SpSy+fU+dcs=";
     };
     meta.homepage = "https://github.com/ovk/endec.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -5995,12 +5995,12 @@ final: prev: {
 
   fastfold = buildVimPlugin {
     pname = "fastfold";
-    version = "5.3-unstable-2026-11-16";
+    version = "5.3-unstable-2026-12-27";
     src = fetchFromGitHub {
       owner = "konfekt";
       repo = "fastfold";
-      rev = "ea0c222d9b12b20a38f32dc033f92612c7521d33";
-      hash = "sha256-PTT8Pei3DcZF0qwRYeFY2ZJv9uEOEaU1SFgLxOQ0ois=";
+      rev = "d9410aa8c09b5a605928d08d564444f6110c1b50";
+      hash = "sha256-b88r6SRdrK41pjFFznoVBMFiF/tm5kOLF7Q/e+TfqiI=";
     };
     meta.homepage = "https://github.com/konfekt/fastfold/";
     meta.license = unfree;
@@ -7003,12 +7003,12 @@ final: prev: {
 
   go-nvim = buildVimPlugin {
     pname = "go.nvim";
-    version = "0.11-unstable-2026-12-15";
+    version = "0.11-unstable-2026-12-25";
     src = fetchFromGitHub {
       owner = "ray-x";
       repo = "go.nvim";
-      rev = "850dca8456b6ed3d4e1b87a6fcb0e838ebddedf7";
-      hash = "sha256-upkwulDEid8NfifQ/Y5yJZlNrohzOCx/CMLx+rmJaZw=";
+      rev = "f1bb410666f724903f5b480eb625be15787924b4";
+      hash = "sha256-xPGpfW8JrQS9pJBF91OwVIWmEbj5wkB5s70OANQ467Y=";
     };
     meta.homepage = "https://github.com/ray-x/go.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -8223,12 +8223,12 @@ final: prev: {
 
   ipynb-nvim = buildVimPlugin {
     pname = "ipynb.nvim";
-    version = "0-unstable-2026-12-07";
+    version = "0-unstable-2026-12-27";
     src = fetchFromGitHub {
       owner = "ajbucci";
       repo = "ipynb.nvim";
-      rev = "298ac5586179280042f3d83aef755d2c014a5ce1";
-      hash = "sha256-h6gaNWi/sDEGVq52CI8iESZh45EW7o7U4AfyKnFmK3g=";
+      rev = "817b759aaad4bc04604ce4725cb9a7f41f65ddaf";
+      hash = "sha256-tVEb2/XAK6jNKlnA8sXXCwAYPHfdeCRV1irsBLQY/LE=";
     };
     meta.homepage = "https://github.com/ajbucci/ipynb.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -8251,12 +8251,12 @@ final: prev: {
 
   iron-nvim = buildVimPlugin {
     pname = "iron.nvim";
-    version = "0-unstable-2026-11-15";
+    version = "0-unstable-2026-12-24";
     src = fetchFromGitHub {
       owner = "Vigemus";
       repo = "iron.nvim";
-      rev = "412bda80063d88f92041322655c35e5c34f341a0";
-      hash = "sha256-QLFQe/nU7E8A2O3K1iyS83+Ow8JLxud0sC/eOBx9iQ8=";
+      rev = "a513340f0934c870a33ab6097035c70d0f86484b";
+      hash = "sha256-Wgxg4USYCV99J6xIqZuKUINBSE0ev21RzhK9WcFsn5k=";
     };
     meta.homepage = "https://github.com/Vigemus/iron.nvim/";
     meta.license = getLicenseFromSpdxId "BSD-3-Clause";
@@ -9567,12 +9567,12 @@ final: prev: {
 
   lspsaga-nvim = buildVimPlugin {
     pname = "lspsaga.nvim";
-    version = "0-unstable-2026-12-19";
+    version = "0-unstable-2026-12-27";
     src = fetchFromGitHub {
       owner = "nvimdev";
       repo = "lspsaga.nvim";
-      rev = "c7bd0de9c3eae7dbf4951ae0fecd8d763c98bad1";
-      hash = "sha256-1s03z87KEnJg470aR9zoBsTgjuW6VaOSXrMnqUYC5EQ=";
+      rev = "9e6924760ae89797ea92a1d96151995aeaa855d4";
+      hash = "sha256-UxRbN7lKZ+S1lSoE4JXIBlFBiMe8q5xFt1bv7Cj2UJE=";
     };
     meta.homepage = "https://github.com/nvimdev/lspsaga.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -11332,12 +11332,12 @@ final: prev: {
 
   neoconf-nvim = buildVimPlugin {
     pname = "neoconf.nvim";
-    version = "1.4.0-unstable-2026-12-24";
+    version = "1.4.0-unstable-2026-12-25";
     src = fetchFromGitHub {
       owner = "folke";
       repo = "neoconf.nvim";
-      rev = "c08955f16a86e51deeb43093ef1994e598e6cd52";
-      hash = "sha256-udqS5XQ2On8kqz4q2FPlEJGUq0Cy0U2HB0MbdsDXq+g=";
+      rev = "06f66d9fc32221109d7b33fa72877839321fd594";
+      hash = "sha256-37bJolV14CInvQoDP7t7qEn76tl0dfY+OEqPBi+VtkU=";
     };
     meta.homepage = "https://github.com/folke/neoconf.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -11388,12 +11388,12 @@ final: prev: {
 
   neoformat = buildVimPlugin {
     pname = "neoformat";
-    version = "0.4.0-unstable-2026-02-24";
+    version = "0.4.0-unstable-2026-12-27";
     src = fetchFromGitHub {
       owner = "sbdchd";
       repo = "neoformat";
-      rev = "9d95e5ca3ab263363758d5b1d7a174a30556ab2d";
-      hash = "sha256-twE2fPXxxWJqZoaNkSG0v6PzyaoDzupx/ji4oI9jlKc=";
+      rev = "04453c6dd6becfe16d66617aa35cbbfb726a585c";
+      hash = "sha256-Do2nWpwBW+O+QJBlwm26YInNq+XdYQwrdlukpkFJg3M=";
     };
     meta.homepage = "https://github.com/sbdchd/neoformat/";
     meta.license = getLicenseFromSpdxId "BSD-2-Clause";
@@ -11416,12 +11416,12 @@ final: prev: {
 
   neogit = buildVimPlugin {
     pname = "neogit";
-    version = "3.0.0-unstable-2026-12-23";
+    version = "3.0.0-unstable-2026-12-26";
     src = fetchFromGitHub {
       owner = "NeogitOrg";
       repo = "neogit";
-      rev = "c8839987084ddcd971f6bee10aeb6de76888c338";
-      hash = "sha256-9FQe972KvNCR/3K52AEHdgVSZVfiaFg0KRWWoG5Qb58=";
+      rev = "cb3e8f74556f816341d5f4525aad596d228d52bd";
+      hash = "sha256-8L1d/cuVa2We9FQqsf17eAJDLMo8DQRZBzXgKWI8LxQ=";
     };
     meta.homepage = "https://github.com/NeogitOrg/neogit/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -12076,12 +12076,12 @@ final: prev: {
 
   neovim-session-manager = buildVimPlugin {
     pname = "neovim-session-manager";
-    version = "0-unstable-2026-01-26";
+    version = "0-unstable-2026-12-26";
     src = fetchFromGitHub {
       owner = "shatur";
       repo = "neovim-session-manager";
-      rev = "89d253a6c68af60b49570044591d5b8701866601";
-      hash = "sha256-d7lXPIy6qJDPvFk8twwkqKUWI205HfTqXMspnVRkng0=";
+      rev = "ccc8e0d5fea5dbc72b7baf8b576e7e70b034f42d";
+      hash = "sha256-AwoGLzYh3g1sSaIZp5VrNg/ZlsIKRCleRi0ZrT6R/cU=";
     };
     meta.homepage = "https://github.com/shatur/neovim-session-manager/";
     meta.license = getLicenseFromSpdxId "GPL-3.0-only";
@@ -12607,12 +12607,12 @@ final: prev: {
 
   nvchad-ui = buildVimPlugin {
     pname = "nvchad-ui";
-    version = "0-unstable-2026-12-24";
+    version = "0-unstable-2026-12-27";
     src = fetchFromGitHub {
       owner = "nvchad";
       repo = "ui";
-      rev = "0ac1eee382861a86fbdfc82c78f6ea70388d6fff";
-      hash = "sha256-o7jULb21eDLOdY8U7nHMe9LNrLULUIqFTM33Xlt7hbU=";
+      rev = "79cf26ec64e4d60d94572dfbf24d3f15b0463a2a";
+      hash = "sha256-dhY5ODe2m/Ye48D7AbXOtEffLgT8ItsV29meM7LWt0s=";
     };
     meta.homepage = "https://github.com/nvchad/ui/";
     meta.license = getLicenseFromSpdxId "GPL-3.0-only";
@@ -13178,12 +13178,12 @@ final: prev: {
 
   nvim-highlite = buildVimPlugin {
     pname = "nvim-highlite";
-    version = "4.22.0-unstable-2026-12-11";
+    version = "4.22.0-unstable-2026-12-27";
     src = fetchFromGitHub {
       owner = "Iron-E";
       repo = "nvim-highlite";
-      rev = "a02b14173941ef4ea4f12cbb6eebfef8555b7232";
-      hash = "sha256-FxuiEKbb4LMUcDSf4uAgvjiylfvbzMh5Ns9xsXCuirU=";
+      rev = "ebb804cafc7de9366e565991b88ffdc02a70e625";
+      hash = "sha256-DjbmQq3xrtorsFAXo54UqRrIxFjL3vsP2MUA73U8NoE=";
     };
     meta.homepage = "https://github.com/Iron-E/nvim-highlite/";
     meta.license = unfree;
@@ -14099,12 +14099,12 @@ final: prev: {
 
   nvim-treesitter = buildVimPlugin {
     pname = "nvim-treesitter";
-    version = "0.10.0-unstable-2026-12-23";
+    version = "0.10.0-unstable-2026-12-26";
     src = fetchFromGitHub {
       owner = "nvim-treesitter";
       repo = "nvim-treesitter";
-      rev = "0ea9b65612c28ea189430686c57c37df9b0b9551";
-      hash = "sha256-6VYPisRbcpHC6VNGb9Ur0X4rrLOBKHbMlxJ9FO/s5K8=";
+      rev = "8ba77e79d8d734ac2184bfee0aaff397d3eb7f49";
+      hash = "sha256-C7GtG+dsrYH6t0KHJAdFkj1jdsBF+ukpHkz97U85p+c=";
     };
     meta.homepage = "https://github.com/nvim-treesitter/nvim-treesitter/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -14211,12 +14211,12 @@ final: prev: {
 
   nvim-ufo = buildVimPlugin {
     pname = "nvim-ufo";
-    version = "1.5.0-unstable-2026-01-11";
+    version = "1.5.0-unstable-2026-12-28";
     src = fetchFromGitHub {
       owner = "kevinhwang91";
       repo = "nvim-ufo";
-      rev = "ab3eb124062422d276fae49e0dd63b3ad1062cfc";
-      hash = "sha256-zISVDb+YwBr5aQ/LdACKJ62eAzvtYVFpon4uh5OjA3A=";
+      rev = "36676edc8862bca33ff323fb7b9d4635ec140f5e";
+      hash = "sha256-Ppjrv/144bU0quUpoMdMSeaRZ/SxuXAF4239F7dvKpQ=";
     };
     meta.homepage = "https://github.com/kevinhwang91/nvim-ufo/";
     meta.license = getLicenseFromSpdxId "BSD-3-Clause";
@@ -15837,12 +15837,12 @@ final: prev: {
 
   refactoring-nvim = buildVimPlugin {
     pname = "refactoring.nvim";
-    version = "0-unstable-2026-12-21";
+    version = "0-unstable-2026-12-26";
     src = fetchFromGitHub {
       owner = "theprimeagen";
       repo = "refactoring.nvim";
-      rev = "6eb1eaf0401a3c51a906a78f546aac4a41378b4c";
-      hash = "sha256-XvB/Kkxt7/kJEuZ6W93pwUHGnLpHuflQec3SX3AZDzI=";
+      rev = "2b0ad21e40f8daa2b52b4c71f327e345b63906c9";
+      hash = "sha256-8yOSNiA1gPbXTQfDIkP/NTqvtvLE3NY0YtNA+B/NGT0=";
     };
     meta.homepage = "https://github.com/theprimeagen/refactoring.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -15893,12 +15893,12 @@ final: prev: {
 
   remote-sshfs-nvim = buildVimPlugin {
     pname = "remote-sshfs.nvim";
-    version = "0.7.2-unstable-2026-04-05";
+    version = "0.7.2-unstable-2026-12-27";
     src = fetchFromGitHub {
       owner = "nosduco";
       repo = "remote-sshfs.nvim";
-      rev = "7a12a1677bbe96ca98f0c713448ac1f518ba09b7";
-      hash = "sha256-ca6DcLR/6HTRdJCinnQWE52VMDxY82cRSqJ7uJFbp9w=";
+      rev = "8f5e6d888b84b8aabb2df0341aed7363780cabc8";
+      hash = "sha256-QNrx4SuXyVlCiXszn77gJCjCCVYZOfn7SyUBo4PkofE=";
     };
     meta.homepage = "https://github.com/nosduco/remote-sshfs.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -17533,12 +17533,12 @@ final: prev: {
 
   tcomment_vim = buildVimPlugin {
     pname = "tcomment_vim";
-    version = "4.00-unstable-2024-03-25";
+    version = "4.00-unstable-2026-12-27";
     src = fetchFromGitHub {
       owner = "tomtom";
       repo = "tcomment_vim";
-      rev = "48ab639a461d9b8344f7fee06cb69b4374863b13";
-      hash = "sha256-D8B16ejQ2csahOa49RCENCA1wRY5N0RGFnqxPjbhNR4=";
+      rev = "91b12037d6fe78b0b04333fd74a13b3d7e99bc54";
+      hash = "sha256-i8XOEGti00GOkkZ2eFCvuYIEiNN6NtOK2Ymhc982vyo=";
     };
     meta.homepage = "https://github.com/tomtom/tcomment_vim/";
     meta.license = getLicenseFromSpdxId "GPL-3.0-only";
@@ -18616,12 +18616,12 @@ final: prev: {
 
   treewalker-nvim = buildVimPlugin {
     pname = "treewalker.nvim";
-    version = "0-unstable-2026-12-12";
+    version = "0-unstable-2026-12-27";
     src = fetchFromGitHub {
       owner = "aaronik";
       repo = "treewalker.nvim";
-      rev = "627bbb3d6720ee18b7c9f2211a78a6963e5cdaf5";
-      hash = "sha256-enohzuzZRHMusDKdPjtUMQzuGP2+n8dAbyLT2kKXtF4=";
+      rev = "08254e7a99557bd3d2238968925675bddcb95a27";
+      hash = "sha256-y4RlAWv/FkFRxCQtUZUtW2i87psHS5QyuKVub3Bv3p0=";
     };
     meta.homepage = "https://github.com/aaronik/treewalker.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -18982,12 +18982,12 @@ final: prev: {
 
   undotree = buildVimPlugin {
     pname = "undotree";
-    version = "6.1-unstable-2026-03-08";
+    version = "6.1-unstable-2026-12-27";
     src = fetchFromGitHub {
       owner = "mbbill";
       repo = "undotree";
-      rev = "6fa6b57cda8459e1e4b2ca34df702f55242f4e4d";
-      hash = "sha256-0fSCkozz9UWkkV1PsCCnIimOHsmXw9jLd9/oF9dLjMk=";
+      rev = "4725ab781112592e8cf13e457d4c13a038c9ebd0";
+      hash = "sha256-6gIAXBVmIN35kd8at1nGF4l/bwTV6eB9AA+xGHgsSJA=";
     };
     meta.homepage = "https://github.com/mbbill/undotree/";
     meta.license = getLicenseFromSpdxId "BSD-3-Clause";
@@ -20648,12 +20648,12 @@ final: prev: {
 
   vim-dadbod-ui = buildVimPlugin {
     pname = "vim-dadbod-ui";
-    version = "0-unstable-2026-12-17";
+    version = "0-unstable-2026-12-27";
     src = fetchFromGitHub {
       owner = "kristijanhusak";
       repo = "vim-dadbod-ui";
-      rev = "1edcd6540ef1b248909734d48db05ed902666d93";
-      hash = "sha256-zJVcnaqBmLMDZKoV2Dx4SAM4+NSgR+l+oXbOnh4HH+Y=";
+      rev = "50d138979ff58fc5c4a7ab756292e43f819ab4eb";
+      hash = "sha256-Y6ENLcZuyjyGyfMhljhDr+3QLaD0zxIChQ5Q7X0+5Ns=";
     };
     meta.homepage = "https://github.com/kristijanhusak/vim-dadbod-ui/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -20928,12 +20928,12 @@ final: prev: {
 
   vim-elixir = buildVimPlugin {
     pname = "vim-elixir";
-    version = "0-unstable-2025-08-02";
+    version = "0-unstable-2026-12-28";
     src = fetchFromGitHub {
       owner = "elixir-editors";
       repo = "vim-elixir";
-      rev = "6dff29176eb35e025bc94b262bf6d4e517e11f7d";
-      hash = "sha256-piKIpnc6FmVxpTnp/arSVMf9ljIT6Ah/CHPMGOEgs0A=";
+      rev = "49f36ece906c80c4a9c7b5fc86c93b38c1ac5204";
+      hash = "sha256-ZANdUjTZSSoNqHkcFKaF7yTGgvuLReZD7cDQ9fBgnZE=";
     };
     meta.homepage = "https://github.com/elixir-editors/vim-elixir/";
     meta.license = unfree;
@@ -21236,12 +21236,12 @@ final: prev: {
 
   vim-floaterm = buildVimPlugin {
     pname = "vim-floaterm";
-    version = "0-unstable-2026-11-28";
+    version = "0-unstable-2026-12-28";
     src = fetchFromGitHub {
       owner = "voldikss";
       repo = "vim-floaterm";
-      rev = "a5eceb4b74284853c9ca6845e83cd81b7c441d06";
-      hash = "sha256-GE+57kab3XV88Y/NEqdKGoyThpEoXnZozaP7SbzMTkA=";
+      rev = "37a6be0a8a17fb4446f5115529dabe29c825879d";
+      hash = "sha256-m+euXZgJ5s4W+T24kILDUmtJM8QFSYmXFWN8UOMnjmI=";
     };
     meta.homepage = "https://github.com/voldikss/vim-floaterm/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -25170,12 +25170,12 @@ final: prev: {
 
   vim-visual-multi = buildVimPlugin {
     pname = "vim-visual-multi";
-    version = "0.5.8-unstable-2024-09-01";
+    version = "0.5.8-unstable-2026-12-27";
     src = fetchFromGitHub {
       owner = "mg979";
       repo = "vim-visual-multi";
-      rev = "a6975e7c1ee157615bbc80fc25e4392f71c344d4";
-      hash = "sha256-KzBWkB/PYph6OfuF0GgNFYgqUAwMYbQQZbaaG9XuWZY=";
+      rev = "d8e526ddda854aae182f6c8a0bb99a5658ec2e12";
+      hash = "sha256-8I/oNfTwGw2rvwqfUoyaOOR0vv+jkwVKIDCiy1awmO4=";
     };
     meta.homepage = "https://github.com/mg979/vim-visual-multi/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -26333,12 +26333,12 @@ final: prev: {
 
   yats-vim = buildVimPlugin {
     pname = "yats.vim";
-    version = "0-unstable-2026-12-13";
+    version = "0-unstable-2026-12-28";
     src = fetchFromGitHub {
       owner = "HerringtonDarkholme";
       repo = "yats.vim";
-      rev = "f526a7f612c6311f4d31f30e899761302f0f7e3d";
-      hash = "sha256-VGpLAN+AqTo3VpedFg9+dcYS/nsnVRC+sUv6YRElaQE=";
+      rev = "e6c37bbfcecf1bc3575da2814d562f77d13f18c5";
+      hash = "sha256-8Rw1HJeMrZg6+Lrx34WCwXv2kmRQoiNmiVGM3FnycHc=";
       fetchSubmodules = true;
     };
     meta.homepage = "https://github.com/HerringtonDarkholme/yats.vim/";
@@ -26419,12 +26419,12 @@ final: prev: {
 
   zellij-nav-nvim = buildVimPlugin {
     pname = "zellij-nav.nvim";
-    version = "0-unstable-2026-10-03";
+    version = "0-unstable-2026-12-25";
     src = fetchFromGitHub {
       owner = "swaits";
       repo = "zellij-nav.nvim";
-      rev = "1ecba144d67cc3d9b0ee4f7cdfd6f2ea78c1353b";
-      hash = "sha256-2EDiLtPEqD/g4hnfYDoMsRxtygCz8XfNAaOgWxa0NBU=";
+      rev = "05642f2363ebe0baae4aee1d0953e3313b936a95";
+      hash = "sha256-+Sg4a4W5VM5jA5+VHyFBW8YAm7W10pRsd8joj3oDA98=";
     };
     meta.homepage = "https://github.com/swaits/zellij-nav.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -26461,12 +26461,12 @@ final: prev: {
 
   zen-nvim = buildVimPlugin {
     pname = "zen.nvim";
-    version = "0-unstable-2026-12-20";
+    version = "0-unstable-2026-12-25";
     src = fetchFromGitHub {
       owner = "sand4rt";
       repo = "zen.nvim";
-      rev = "599a764bc9ab6dea6bf78037cfaf436b03d00bc7";
-      hash = "sha256-eYqcG6te8Kl3yfiQK/WZZcfz8H3Z+fSn686hVO4VFtM=";
+      rev = "2fbe4e070823b50de17a8a57c6883eb292ae9b4a";
+      hash = "sha256-BD5KmQQFKN+w4HY7/wDMxOhaf+FBkpsLhMpJNqZ+qOw=";
     };
     meta.homepage = "https://github.com/sand4rt/zen.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
