From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vimPlugins: updates
Date: Wed, 12 Sep 2018 06:53:29 +0000
Message-ID: <46561.patch.4daba543aa9c@nixpkgs.nixlore.dev>
In-Reply-To: <46561@nixpkgs.nixlore.dev>
References: <46561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46561/commits/4daba543aa9ce1769cff961df3757c743b783ea0
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/generated.nix | 46 ++++++++++++++---------------
 1 file changed, 23 insertions(+), 23 deletions(-)

diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
index 88a91824ea06..905de1b5b8ab 100644
--- a/pkgs/misc/vim-plugins/generated.nix
+++ b/pkgs/misc/vim-plugins/generated.nix
@@ -43,12 +43,12 @@
   };
 
   ale = buildVimPluginFrom2Nix {
-    name = "ale-2018-09-10";
+    name = "ale-2018-09-11";
     src = fetchFromGitHub {
       owner = "w0rp";
       repo = "ale";
-      rev = "99e9417ef901824200040c6a2d3e84f2e0ff4b8e";
-      sha256 = "1y7yp1wyghhgvmylkbdi3wbvqcw026mfaajhgna53xd3fl7z3bgd";
+      rev = "78af99c2566ef8fed443ce253e0de9323b9e5043";
+      sha256 = "0c0bcr5x73fzfmsx65pc4f9j7d9m2z6wq81nyqnn81g3ws96axih";
     };
   };
 
@@ -334,12 +334,12 @@
   };
 
   denite-nvim = buildVimPluginFrom2Nix {
-    name = "denite-nvim-2018-09-05";
+    name = "denite-nvim-2018-09-11";
     src = fetchFromGitHub {
       owner = "shougo";
       repo = "denite.nvim";
-      rev = "2771c7ae323c2a24341e0f6a83b81f1a1559df0c";
-      sha256 = "07gmrsn815i91wzw9d326kwlph9bqcli75dzg6c8gl0r5vib2v5b";
+      rev = "0fdbdfb154a84bd76deb51ad5159c52779bbe110";
+      sha256 = "0qc6b731g66rbpcss6dss9ak5npdg52pb7v11mc07f534fksqrpj";
     };
   };
 
@@ -529,12 +529,12 @@
   };
 
   fzf-vim = buildVimPluginFrom2Nix {
-    name = "fzf-vim-2018-09-07";
+    name = "fzf-vim-2018-09-12";
     src = fetchFromGitHub {
       owner = "junegunn";
       repo = "fzf.vim";
-      rev = "8fa84e0fdf97842d94caee8d50584836edf5b509";
-      sha256 = "0di5xmd3i9m034npr6zc1f793jcj1vsy95wdyhpf55b6hclm7bbd";
+      rev = "c3954d294a0f6c4fb5a46a1839cd42ec26767dea";
+      sha256 = "0pipa7vgx4vkaysyf195yphggxj5kki66yksfvdvw6yxiicap1ml";
     };
   };
 
@@ -849,12 +849,12 @@
   };
 
   neomake = buildVimPluginFrom2Nix {
-    name = "neomake-2018-09-09";
+    name = "neomake-2018-09-11";
     src = fetchFromGitHub {
       owner = "benekastah";
       repo = "neomake";
-      rev = "11c6797b258dfe1c0b4ee8536f2bb961003a3f76";
-      sha256 = "0lsrz6m29ghhz57m1ay2v26i0838czhmm6a06yfy39dy99sa02il";
+      rev = "f5d411eb9598b0e82187431a49598f3dce1f9484";
+      sha256 = "1v2ggn8bm0mp6bjyiqf9ria8jmqs4risqdwhcbj77l95ka3znx9z";
     };
   };
 
@@ -913,8 +913,8 @@
     src = fetchFromGitHub {
       owner = "scrooloose";
       repo = "nerdtree";
-      rev = "15d06b676dfcd92ac9a0bc375668d127f9822539";
-      sha256 = "1v1w4yg6mgmz0q00in0y46wcmcgh6gxx8szws5cmvwv43d5c18qs";
+      rev = "b3804dcd71471505048c8a75f301539fc2dce081";
+      sha256 = "0waa6hw9jqxy1jxcm0bx53n0cpindin9jdd5s6jh7310psqpwi1x";
     };
   };
 
@@ -1969,12 +1969,12 @@
   };
 
   vim-ghost = buildVimPluginFrom2Nix {
-    name = "vim-ghost-2018-08-23";
+    name = "vim-ghost-2018-09-12";
     src = fetchFromGitHub {
       owner = "raghur";
       repo = "vim-ghost";
-      rev = "666a76c0783270eeb1ac1e0027df6f801a067bfd";
-      sha256 = "1c5jyipcj4hi703dcdim1123p2yp4h67ci4f9kgaz9h65lmz4xn5";
+      rev = "4e06bc238d23e6eb245a766105c62344a132b3f4";
+      sha256 = "1n5m7xbv4i0bwdqm39n9j6brbjayk4cpq38sqqbvgh3lia7nkbpv";
     };
   };
 
@@ -2019,12 +2019,12 @@
   };
 
   vim-go = buildVimPluginFrom2Nix {
-    name = "vim-go-2018-09-10";
+    name = "vim-go-2018-09-11";
     src = fetchFromGitHub {
       owner = "fatih";
       repo = "vim-go";
-      rev = "5b9058e1232786c682be79b8a00510d3bd63eba9";
-      sha256 = "14jcjdq48cnpdvp6k2lanr1chvkgky7xnz8zbcqhw2ma27zy16jf";
+      rev = "925447051422b471490a85bcb196a27c4625b225";
+      sha256 = "0g41i22hr0iq1mpbv0cpzc9h6mwhncn3jv6ydhvbpvjpg8yd3wxg";
     };
   };
 
@@ -2720,12 +2720,12 @@
   };
 
   vim-snippets = buildVimPluginFrom2Nix {
-    name = "vim-snippets-2018-09-03";
+    name = "vim-snippets-2018-09-11";
     src = fetchFromGitHub {
       owner = "honza";
       repo = "vim-snippets";
-      rev = "1a08e283d48b4a1ada1fbcc7c363ee040aeec0c9";
-      sha256 = "0ska56i77dd2n2c428c9hsl2zskyag41xfsl5dg00dyjv4amvnin";
+      rev = "225647b65522b7421a22f138b9b0a10833d39551";
+      sha256 = "1ngdv1rsaa0w742k4bb942x0pd7pmjh7nghkiiv1hl8cryrwhix5";
     };
   };
 
