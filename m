From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] vimPlugins: update on 2026-12-31
Date: Fri, 28 Aug 2026 20:54:41 +0000
Message-ID: <557507.patch.560f43751b66@nixpkgs.nixlore.dev>
In-Reply-To: <557507@nixpkgs.nixlore.dev>
References: <557507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557507/commits/560f43751b66bcd00547a3f6fa9fd1c9d671e220
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260828205441.i9AeABcN7OvN5wJmsrLxGqGynTxx-P6sfgbJL-MjarI@z>

---
 .../editors/vim/plugins/generated.nix         | 150 +++++++++---------
 1 file changed, 75 insertions(+), 75 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 2edd83b9be9b..ccb63c62ba54 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -461,12 +461,12 @@ final: prev: {
 
   SchemaStore-nvim = buildVimPlugin {
     pname = "SchemaStore.nvim";
-    version = "0-unstable-2026-12-27";
+    version = "0-unstable-2026-12-29";
     src = fetchFromGitHub {
       owner = "b0o";
       repo = "SchemaStore.nvim";
-      rev = "c0d0c784f2be152608edd9ce14d0a5142f0f2891";
-      hash = "sha256-NbGH/Yda3LPrcsjuH+FvAWxjaAV6jLQENeGZjtwVpZE=";
+      rev = "9653e27aa10ea31111e265f17702a9ccc8db7a0e";
+      hash = "sha256-kNfCU+jJdMeT05DykJtmEGTedycIH/wbcsnfN0/MSZM=";
     };
     meta.homepage = "https://github.com/b0o/SchemaStore.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -1527,12 +1527,12 @@ final: prev: {
 
   aw-watcher-vim = buildVimPlugin {
     pname = "aw-watcher-vim";
-    version = "0-unstable-2026-12-26";
+    version = "0-unstable-2026-12-30";
     src = fetchFromGitHub {
       owner = "ActivityWatch";
       repo = "aw-watcher-vim";
-      rev = "1f973fa9217fe9e58303c0a59a2798ef4fcafd8d";
-      hash = "sha256-dFbrdeJEs6eXo+grr0oi/JfkgN9tLhl42mJ5ZCIfNI8=";
+      rev = "253d6ea7f3fe5404f780bf12419feb02d64f713d";
+      hash = "sha256-3tDykFzmDuebWM7LoDo8h/wrAGVfSUFSfuyLMrcc31I=";
     };
     meta.homepage = "https://github.com/ActivityWatch/aw-watcher-vim/";
     meta.license = unfree;
@@ -2730,12 +2730,12 @@ final: prev: {
 
   cmake-tools-nvim = buildVimPlugin {
     pname = "cmake-tools.nvim";
-    version = "0-unstable-2026-12-24";
+    version = "0-unstable-2026-12-31";
     src = fetchFromGitHub {
       owner = "Civitasv";
       repo = "cmake-tools.nvim";
-      rev = "56338e1e2c58b4a94db969251cab4963d3fc241a";
-      hash = "sha256-j6tpni4rrvEaVoil77BvrziG+Ero14ssrMRdCYMAKwY=";
+      rev = "66fb9536682690d3533c122654c7bbeec89bf3af";
+      hash = "sha256-b01L0ykJ6nKfGbTF45Ff4fwkK2bruElrIw9GXA97g1M=";
     };
     meta.homepage = "https://github.com/Civitasv/cmake-tools.nvim/";
     meta.license = getLicenseFromSpdxId "GPL-3.0-only";
@@ -3569,12 +3569,12 @@ final: prev: {
 
   coc-nvim = buildVimPlugin {
     pname = "coc.nvim";
-    version = "0.0.82-unstable-2026-12-23";
+    version = "0.0.82-unstable-2026-12-29";
     src = fetchFromGitHub {
       owner = "neoclide";
       repo = "coc.nvim";
-      rev = "2314ea9892c93a190c35b9aad0a0e069aac19076";
-      hash = "sha256-Cir8RxAwULO1J2aBHMZ79FwffiN7YESx0EY4EmvwYiU=";
+      rev = "92cdbf4036967980a695b34b81b86d773a9eecb2";
+      hash = "sha256-TEEF/7TwVr0XL1PXMOvvkF1Cb/pV5LQMKEukvY8ViWE=";
     };
     meta.homepage = "https://github.com/neoclide/coc.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -4424,12 +4424,12 @@ final: prev: {
 
   csv-vim = buildVimPlugin {
     pname = "csv.vim";
-    version = "0-unstable-2026-12-27";
+    version = "0-unstable-2026-12-30";
     src = fetchFromGitHub {
       owner = "chrisbra";
       repo = "csv.vim";
-      rev = "012e33943aa5a1355ead40b717bcd2c003b554ce";
-      hash = "sha256-adXxg8LENGOl7AhdG63uX9Ss0+DWzLP65npdqeSFrIQ=";
+      rev = "39147a36e749bb12c27b5fdaa81d1dc90c1787d2";
+      hash = "sha256-WxUNmn/ZSmZmRh3f6uWfN1vhEju1bMKKWPDjsqPIpzg=";
     };
     meta.homepage = "https://github.com/chrisbra/csv.vim/";
     meta.license = getLicenseFromSpdxId "Vim";
@@ -4662,12 +4662,12 @@ final: prev: {
 
   dashboard-nvim = buildVimPlugin {
     pname = "dashboard-nvim";
-    version = "0-unstable-2026-12-27";
+    version = "0-unstable-2026-12-30";
     src = fetchFromGitHub {
       owner = "nvimdev";
       repo = "dashboard-nvim";
-      rev = "fdc977ef53297ace518481dddb6e3eb7e25d84d3";
-      hash = "sha256-svJeaY19fSvxXOpY9vbWnDL5liAd+FnFuzkVzA9U1j0=";
+      rev = "e12bf66a9aa287c1cbaf249ec8a91d865e4d3368";
+      hash = "sha256-rKUpd51CSo4wabeTOV8E0ga4H7yTz51CsU/ZX0NvThI=";
     };
     meta.homepage = "https://github.com/nvimdev/dashboard-nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -5856,12 +5856,12 @@ final: prev: {
 
   endec-nvim = buildVimPlugin {
     pname = "endec.nvim";
-    version = "0-unstable-2026-12-27";
+    version = "0-unstable-2026-12-30";
     src = fetchFromGitHub {
       owner = "ovk";
       repo = "endec.nvim";
-      rev = "69b814451af93bc693705500d0c12e2c750190e7";
-      hash = "sha256-CaIkuU75L68Uah6+cHL6zMEkmgh5nLm+SpSy+fU+dcs=";
+      rev = "538ebb358fda2aa5da27d7431a051ca8f71c2afb";
+      hash = "sha256-+8b+vuBTpE41t8ff4e0SM1l17egiqjKNuu0bkezFiuY=";
     };
     meta.homepage = "https://github.com/ovk/endec.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -6163,12 +6163,12 @@ final: prev: {
 
   fimloom-nvim = buildVimPlugin {
     pname = "fimloom.nvim";
-    version = "0.2.1-unstable-2026-12-22";
+    version = "0.2.1-unstable-2026-12-30";
     src = fetchFromGitHub {
       owner = "AnkurAlpha";
       repo = "fimloom.nvim";
-      rev = "791b3d1a56f4a1d7dfe6349e1dd63a776d72531f";
-      hash = "sha256-qQZyresFwe3FkpQ6zJb5FkB9UwqeM+nzEx3Uf7t5NO8=";
+      rev = "baaccc7960f5ca17429832df00402bc95faf7e62";
+      hash = "sha256-XTiRyvNFDbqEouRC6lmHZeLh5Mw0+DGPm1yjd2Os9mI=";
     };
     meta.homepage = "https://github.com/AnkurAlpha/fimloom.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -6935,11 +6935,11 @@ final: prev: {
 
   gitlab-vim = buildVimPlugin {
     pname = "gitlab.vim";
-    version = "1.1.0-unstable-2026-12-17";
+    version = "1.1.0-unstable-2026-12-29";
     src = fetchgit {
       url = "https://gitlab.com/gitlab-org/editor-extensions/gitlab.vim";
-      rev = "1f3f517238f0c8c45da737f2699be100dc686163";
-      hash = "sha256-Bi+Rgt5gbw3sng2Ai5z1q4osVomLm05NczAIUQhCtVs=";
+      rev = "a20dc1cd5654ee87d8e4cafbaba47909d7ce1917";
+      hash = "sha256-V+TGssYe01L3AGkypet8qNq4AJRgK8Wo89vpdYiVN0g=";
     };
     meta.homepage = "https://gitlab.com/gitlab-org/editor-extensions/gitlab.vim";
     meta.license = unfree;
@@ -9595,12 +9595,12 @@ final: prev: {
 
   lspsaga-nvim = buildVimPlugin {
     pname = "lspsaga.nvim";
-    version = "0-unstable-2026-12-27";
+    version = "0-unstable-2026-12-31";
     src = fetchFromGitHub {
       owner = "nvimdev";
       repo = "lspsaga.nvim";
-      rev = "9e6924760ae89797ea92a1d96151995aeaa855d4";
-      hash = "sha256-UxRbN7lKZ+S1lSoE4JXIBlFBiMe8q5xFt1bv7Cj2UJE=";
+      rev = "85bee7291599fd89071dcf4542810e0220974914";
+      hash = "sha256-knFJm3fMidoNn87rGySImtDHOwDzP8kaRf10i2rDePE=";
     };
     meta.homepage = "https://github.com/nvimdev/lspsaga.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -11374,12 +11374,12 @@ final: prev: {
 
   neoconf-nvim = buildVimPlugin {
     pname = "neoconf.nvim";
-    version = "1.4.0-unstable-2026-12-25";
+    version = "1.4.0-unstable-2026-12-29";
     src = fetchFromGitHub {
       owner = "folke";
       repo = "neoconf.nvim";
-      rev = "06f66d9fc32221109d7b33fa72877839321fd594";
-      hash = "sha256-37bJolV14CInvQoDP7t7qEn76tl0dfY+OEqPBi+VtkU=";
+      rev = "3eb50db027fd81846e6bb966c4300d9b53ecb643";
+      hash = "sha256-GE51PmbJtl+tsXSltA0cGzodohMWpiePC2kEN7t/DFI=";
     };
     meta.homepage = "https://github.com/folke/neoconf.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -11458,12 +11458,12 @@ final: prev: {
 
   neogit = buildVimPlugin {
     pname = "neogit";
-    version = "3.0.0-unstable-2026-12-26";
+    version = "3.0.0-unstable-2026-12-31";
     src = fetchFromGitHub {
       owner = "NeogitOrg";
       repo = "neogit";
-      rev = "cb3e8f74556f816341d5f4525aad596d228d52bd";
-      hash = "sha256-8L1d/cuVa2We9FQqsf17eAJDLMo8DQRZBzXgKWI8LxQ=";
+      rev = "9bbf552d0dc59d57ae4741dcede7ae403f9e534e";
+      hash = "sha256-qXlRkDmETYWMhItR/MPVM0MshEL2sg46pKtYdiTDU5g=";
     };
     meta.homepage = "https://github.com/NeogitOrg/neogit/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -14155,12 +14155,12 @@ final: prev: {
 
   nvim-treesitter = buildVimPlugin {
     pname = "nvim-treesitter";
-    version = "0.10.0-unstable-2026-12-26";
+    version = "0.10.0-unstable-2026-12-30";
     src = fetchFromGitHub {
       owner = "nvim-treesitter";
       repo = "nvim-treesitter";
-      rev = "8ba77e79d8d734ac2184bfee0aaff397d3eb7f49";
-      hash = "sha256-C7GtG+dsrYH6t0KHJAdFkj1jdsBF+ukpHkz97U85p+c=";
+      rev = "cd617932b93b88306d0e54dfd74b1b79e94ab17a";
+      hash = "sha256-qlyOqrbuIT3Q9myKFQTKrxH5BWF88RZslMBJha+yJi4=";
     };
     meta.homepage = "https://github.com/nvim-treesitter/nvim-treesitter/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -15893,12 +15893,12 @@ final: prev: {
 
   refactoring-nvim = buildVimPlugin {
     pname = "refactoring.nvim";
-    version = "0-unstable-2026-12-26";
+    version = "0-unstable-2026-12-28";
     src = fetchFromGitHub {
       owner = "theprimeagen";
       repo = "refactoring.nvim";
-      rev = "2b0ad21e40f8daa2b52b4c71f327e345b63906c9";
-      hash = "sha256-8yOSNiA1gPbXTQfDIkP/NTqvtvLE3NY0YtNA+B/NGT0=";
+      rev = "0624c15f4073e8bbaa335deba189f5730b060897";
+      hash = "sha256-GERoSlRjNUxq3daFJpHsOq/S71H17hpFDVWA2/1ccBw=";
     };
     meta.homepage = "https://github.com/theprimeagen/refactoring.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -17505,12 +17505,12 @@ final: prev: {
 
   tagbar = buildVimPlugin {
     pname = "tagbar";
-    version = "3.1.1-unstable-2026-06-14";
+    version = "3.1.1-unstable-2026-12-28";
     src = fetchFromGitHub {
       owner = "preservim";
       repo = "tagbar";
-      rev = "07cb8247487208124978daff8e13624667635457";
-      hash = "sha256-bezgPiUz5EKKjTLuP6SpWGRCEYo8VXGvoF96qhR0aF8=";
+      rev = "9a10ce77fe52c147d52af15ef8ffc77b0da5338f";
+      hash = "sha256-4eDZqlNUhRZy0Ekpp0/9et0fPTVGHgYKdG1cY+bpQnc=";
     };
     meta.homepage = "https://github.com/preservim/tagbar/";
     meta.license = unfree;
@@ -17603,12 +17603,12 @@ final: prev: {
 
   tcomment_vim = buildVimPlugin {
     pname = "tcomment_vim";
-    version = "4.00-unstable-2026-12-27";
+    version = "4.00-unstable-2026-12-30";
     src = fetchFromGitHub {
       owner = "tomtom";
       repo = "tcomment_vim";
-      rev = "91b12037d6fe78b0b04333fd74a13b3d7e99bc54";
-      hash = "sha256-i8XOEGti00GOkkZ2eFCvuYIEiNN6NtOK2Ymhc982vyo=";
+      rev = "7e091a9ef59a192e4f51eda14159fb1182ede84c";
+      hash = "sha256-ZYtRahDD1KWvk7GGMQNcWI8KwhAD0trPs8o24dIujf4=";
     };
     meta.homepage = "https://github.com/tomtom/tcomment_vim/";
     meta.license = getLicenseFromSpdxId "GPL-3.0-only";
@@ -18672,12 +18672,12 @@ final: prev: {
 
   treesj = buildVimPlugin {
     pname = "treesj";
-    version = "0-unstable-2026-09-23";
+    version = "0-unstable-2026-12-30";
     src = fetchFromGitHub {
       owner = "Wansmer";
       repo = "treesj";
-      rev = "9f349ba62c524f065d6f43254d731ddf8319b9bf";
-      hash = "sha256-8U+TKUyRBZ2o7Ue3ibUEkSSlNZEzaWH6o3LtKetDeIk=";
+      rev = "7ab2432ad90ea6eaa2aef21d9a445b1c8f193bdf";
+      hash = "sha256-szu4upB8IfB4duVD++7xvZhPT7li1AXxaagBV0or6i0=";
     };
     meta.homepage = "https://github.com/Wansmer/treesj/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -19052,12 +19052,12 @@ final: prev: {
 
   undotree = buildVimPlugin {
     pname = "undotree";
-    version = "6.1-unstable-2026-12-27";
+    version = "6.1-unstable-2026-12-29";
     src = fetchFromGitHub {
       owner = "mbbill";
       repo = "undotree";
-      rev = "4725ab781112592e8cf13e457d4c13a038c9ebd0";
-      hash = "sha256-6gIAXBVmIN35kd8at1nGF4l/bwTV6eB9AA+xGHgsSJA=";
+      rev = "30e9705897f3c4a58a883f5350eaa6c36179d7ac";
+      hash = "sha256-UcNmUHsjK9/9V1qv7h9gE99Hug9B2qKAg+iMAfctOB4=";
     };
     meta.homepage = "https://github.com/mbbill/undotree/";
     meta.license = getLicenseFromSpdxId "BSD-3-Clause";
@@ -19066,12 +19066,12 @@ final: prev: {
 
   unicode-vim = buildVimPlugin {
     pname = "unicode.vim";
-    version = "21-unstable-2026-06-24";
+    version = "21-unstable-2026-12-30";
     src = fetchFromGitHub {
       owner = "chrisbra";
       repo = "unicode.vim";
-      rev = "762993f8a8070c3126323a076510cf10de2ff3ce";
-      hash = "sha256-Pc5tGq6DoiZUK98PbJrI7AKFjw6koGaPgiw2BbCb3cs=";
+      rev = "8235a4e3193bd42260603ab779e0aa55b64198fc";
+      hash = "sha256-igZguG12qbICqAVttAJZMCy5SDO/zbWULRttLNVmTqk=";
     };
     meta.homepage = "https://github.com/chrisbra/unicode.vim/";
     meta.license = unfree;
@@ -20816,12 +20816,12 @@ final: prev: {
 
   vim-dirvish = buildVimPlugin {
     pname = "vim-dirvish";
-    version = "1.0-unstable-2026-11-24";
+    version = "1.0-unstable-2026-12-28";
     src = fetchFromGitHub {
       owner = "justinmk";
       repo = "vim-dirvish";
-      rev = "a92cb792b0246e757c5c1e86acee054d670a206d";
-      hash = "sha256-3toIF/acOD2ZSdKLpqtAV6/ewpiBcgQg45HT+TjVRec=";
+      rev = "04dc346a98bdfadd5027c0c550d66ba8914e6a6a";
+      hash = "sha256-y9ipLlHkH1wRS6TzQl4Eq1cAd8Pg9q2P3s0UFmkeQiU=";
     };
     meta.homepage = "https://github.com/justinmk/vim-dirvish/";
     meta.license = unfree;
@@ -21853,12 +21853,12 @@ final: prev: {
 
   vim-highlightedyank = buildVimPlugin {
     pname = "vim-highlightedyank";
-    version = "0-unstable-2024-12-31";
+    version = "0-unstable-2026-12-30";
     src = fetchFromGitHub {
       owner = "machakann";
       repo = "vim-highlightedyank";
-      rev = "285a61425e79742997bbde76a91be6189bc988fb";
-      hash = "sha256-OTwLJgQa4/aTmxBqL5YBifsINwWVIrvEwaaZiO8WRcM=";
+      rev = "e795b49cfd521fe01ec53f7e055b136af77648d2";
+      hash = "sha256-PYVbNQ7Zh7zeimfqd0Ww8/tsESWZNiJ7Vr3KljMYhcA=";
     };
     meta.homepage = "https://github.com/machakann/vim-highlightedyank/";
     meta.license = unfree;
@@ -24234,12 +24234,12 @@ final: prev: {
 
   vim-signify = buildVimPlugin {
     pname = "vim-signify";
-    version = "1.9-unstable-2026-10-06";
+    version = "1.9-unstable-2026-12-30";
     src = fetchFromGitHub {
       owner = "mhinz";
       repo = "vim-signify";
-      rev = "e7557022f94270e887cbb391a746c1818e570d7f";
-      hash = "sha256-2XpsqDJcbH63ZIeRGLipExquw8fIIdw4civn7angsIQ=";
+      rev = "daacc84d048cf969f141534b0f31be087ea0c35c";
+      hash = "sha256-D/px80vy4awzz5MIJSs0BcUS2uVw/J4pjaGe7kVVaAQ=";
     };
     meta.homepage = "https://github.com/mhinz/vim-signify/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -24721,12 +24721,12 @@ final: prev: {
 
   vim-table-mode = buildVimPlugin {
     pname = "vim-table-mode";
-    version = "4.8.1-unstable-2025-11-22";
+    version = "4.8.1-unstable-2026-12-31";
     src = fetchFromGitHub {
       owner = "dhruvasagar";
       repo = "vim-table-mode";
-      rev = "bb025308a45c67c7c8f0763ba37bc2ee3f534df0";
-      hash = "sha256-oHK0dJKBd4i412JhMrHW51U3/rL6Qy4CFXT9RNFGeFY=";
+      rev = "fb12027eeea559f3b0568ff9e50424a02b40a1c7";
+      hash = "sha256-rOHlcsN68Q4b0OTkGjLmhtsTg/gUioHm/6+9hI8yS8s=";
     };
     meta.homepage = "https://github.com/dhruvasagar/vim-table-mode/";
     meta.license = unfree;
@@ -25604,12 +25604,12 @@ final: prev: {
 
   vimade = buildVimPlugin {
     pname = "vimade";
-    version = "2.5.1-unstable-2026-09-29";
+    version = "2.5.1-unstable-2026-12-30";
     src = fetchFromGitHub {
       owner = "TaDaa";
       repo = "vimade";
-      rev = "bc6e2d3031b81de39e7b48d20f62ea716a97446d";
-      hash = "sha256-l+mkcdIdcQOIy+licmNE4NdeTmwrfnnky7QFbn5nk+4=";
+      rev = "65ffa5d5954255d4a69c497a4408c8ab437380b4";
+      hash = "sha256-9Uu7sriiZH/7mhYlvXqoauNF329Tava6Vb47yD/V6NU=";
     };
     meta.homepage = "https://github.com/TaDaa/vimade/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -25843,12 +25843,12 @@ final: prev: {
 
   vista-vim = buildVimPlugin {
     pname = "vista.vim";
-    version = "0-unstable-2024-12-11";
+    version = "0-unstable-2026-12-29";
     src = fetchFromGitHub {
       owner = "liuchengxu";
       repo = "vista.vim";
-      rev = "1e90efad6e32c4f7d16b1ca8f49bf63d0693802e";
-      hash = "sha256-7k94AyzOx4Iqwu1Vns4i69/NR1uWlwouOB0UL9VsdL0=";
+      rev = "9b8e2e0650ac462c087fc447ca50107ba4232e6e";
+      hash = "sha256-kA9ALC9kBHT0ZfRfgJOnjeQkklZk4ySvmEy+jyYjuMI=";
     };
     meta.homepage = "https://github.com/liuchengxu/vista.vim/";
     meta.license = getLicenseFromSpdxId "MIT";
