From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vimPlugins: update
Date: Tue, 08 Jan 2019 21:06:24 +0000
Message-ID: <53670.patch.114a9e6bd49e@nixpkgs.nixlore.dev>
In-Reply-To: <53670@nixpkgs.nixlore.dev>
References: <53670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53670/commits/114a9e6bd49e9634ccc66c72f9b106b39ad354b4
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/generated.nix | 195 ++++++++++++++--------------
 1 file changed, 98 insertions(+), 97 deletions(-)

diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
index c4772d65dbd7..cdb747daca3c 100644
--- a/pkgs/misc/vim-plugins/generated.nix
+++ b/pkgs/misc/vim-plugins/generated.nix
@@ -61,12 +61,12 @@ let
 
   ale = buildVimPluginFrom2Nix {
     pname = "ale";
-    version = "2018-12-20";
+    version = "2019-01-08";
     src = fetchFromGitHub {
       owner = "w0rp";
       repo = "ale";
-      rev = "73ca1e71918a0b50b7bbcbed91857c3618ad93cc";
-      sha256 = "0q2wmpprr6mva6k7d8280cpf8ia6g7fbzw309fb0291y7241v5j1";
+      rev = "f23811770a8104346b7e9ccc6e586da828c8f41d";
+      sha256 = "07njkd4nm8rc64mzhn1qvm8m8fm1771m46yp86xx0l49cxvrn336";
     };
   };
 
@@ -83,12 +83,12 @@ let
 
   ansible-vim = buildVimPluginFrom2Nix {
     pname = "ansible-vim";
-    version = "2.0";
+    version = "2018-07-01";
     src = fetchFromGitHub {
       owner = "pearofducks";
       repo = "ansible-vim";
-      rev = "01d0e7d4b87936d9cfe5a6038a6c9cec409a3c15";
-      sha256 = "14x7lxwvfrvi27qmffh66fpc3fk21xkzfzps0vx6n3n7h56a7r2g";
+      rev = "f1c9be3cdca55c90cc190f8fc38c6c8ac7e8d371";
+      sha256 = "0hjqrm4n4nyj39afq8xa0kfzdfqvc3vz2p72pz7mvlsqbcic3zs8";
     };
   };
 
@@ -127,12 +127,12 @@ let
 
   awesome-vim-colorschemes = buildVimPluginFrom2Nix {
     pname = "awesome-vim-colorschemes";
-    version = "2018-12-16";
+    version = "2018-12-31";
     src = fetchFromGitHub {
       owner = "rafi";
       repo = "awesome-vim-colorschemes";
-      rev = "680930f34bf5d4007dbaee66aba2dd688cbb3098";
-      sha256 = "0jk4fm2ivf6r91yra7ddyxfbh2swf315zvmrm5ym605xcsiwv0nw";
+      rev = "b4acabd696ee5d52e07c46c0f378b3f9c3072b7a";
+      sha256 = "0g1mlqlvd354lha6v6f5yssm3nk6r5c778vqijlj76lkrdxi38wq";
     };
   };
 
@@ -392,12 +392,12 @@ let
 
   denite-nvim = buildVimPluginFrom2Nix {
     pname = "denite-nvim";
-    version = "2018-12-24";
+    version = "2018-12-31";
     src = fetchFromGitHub {
       owner = "Shougo";
       repo = "denite.nvim";
-      rev = "f20cd55d249712dd4d5ab7c2b9d8b7f0005c6290";
-      sha256 = "0g31p4n1hvl0vxn7gczbkfs6bvfhabmyfggcc5sfsd27chf49q43";
+      rev = "65bce80f269016d99e305cf710bd563fd07eb551";
+      sha256 = "1bz5ww3bbfyxwpfwi8rfw99qhdmqij1cdk6mfs0xsfl9k8xipmnz";
     };
   };
 
@@ -472,23 +472,23 @@ let
 
   deoplete-ternjs = buildVimPluginFrom2Nix {
     pname = "deoplete-ternjs";
-    version = "2018-11-29";
+    version = "2019-01-03";
     src = fetchFromGitHub {
       owner = "carlitux";
       repo = "deoplete-ternjs";
-      rev = "ebdc48ecd29f8cae0659e5cdd2c30bd869839ca8";
-      sha256 = "19zlgnavlqqq4rqwa1j1wglg921xdjhy8c71wfgh5492gmm1vr5x";
+      rev = "185b01109fac17ad7e56ce542df6d689e94f65a6";
+      sha256 = "1a78yk2d9navbmlk2y45qygv3las5xlhfvnw9l3mkijsira1v8ib";
     };
   };
 
   deoplete-nvim = buildVimPluginFrom2Nix {
     pname = "deoplete-nvim";
-    version = "2018-12-27";
+    version = "2019-01-07";
     src = fetchFromGitHub {
       owner = "Shougo";
       repo = "deoplete.nvim";
-      rev = "dc745e2a97025310c5439d304b5a8486550384bc";
-      sha256 = "1y6ygh3qvcgzxj1kg2lw9mxpa7y3q4cbkhryg771863nxg66wdzs";
+      rev = "bf6db3bede2097a0f5572aea19fffc3b98e6a884";
+      sha256 = "08v8c49mwp2zxdkm7w0gc8l4f48vqgc17h8c2v77nd5bddb2agxk";
     };
   };
 
@@ -584,23 +584,23 @@ let
 
   fastfold = buildVimPluginFrom2Nix {
     pname = "fastfold";
-    version = "2018-09-24";
+    version = "2019-01-08";
     src = fetchFromGitHub {
       owner = "konfekt";
       repo = "fastfold";
-      rev = "cdd44dcf54dd6900e9699e957ba4b203d3021d1d";
-      sha256 = "1a7x026cjd6nc9l0gx3cvfvhwalxj8d4361yvy6krpjaha4yk43j";
+      rev = "50b11c5617d06e2fd8c3165f8aa258bf1c8467c6";
+      sha256 = "07sfjfi45xzgkkiiaydb01kgmgym42r826njc3xh0b0xrq2a4fid";
     };
   };
 
   ferret = buildVimPluginFrom2Nix {
     pname = "ferret";
-    version = "2018-12-25";
+    version = "2019-01-08";
     src = fetchFromGitHub {
       owner = "wincent";
       repo = "ferret";
-      rev = "890a01f85a5ac50ad16f151aacd828b31cbe6889";
-      sha256 = "0882mxa5n1cbvq4vzxnv2d5id3lxbv23anjrilbnkklgk1i5fq47";
+      rev = "6a0b0848c4b85e1edaa5712d943589b973c0480a";
+      sha256 = "0cf4lcn4rnay0g1x4nlfpfpd54han2psy84mmyax3jnpw0m2z8ff";
     };
   };
 
@@ -640,12 +640,12 @@ let
 
   fugitive-gitlab-vim = buildVimPluginFrom2Nix {
     pname = "fugitive-gitlab-vim";
-    version = "2018-07-04";
+    version = "2019-01-05";
     src = fetchFromGitHub {
       owner = "shumphrey";
       repo = "fugitive-gitlab.vim";
-      rev = "b8e7b6986c5d13f3e2de2163816af06f74a6f838";
-      sha256 = "1lvll9hjqsm79f0ls84d8b8s12043b9p5qa4i6iwf3v1qbq7kb8d";
+      rev = "43a13dbbc9aae85338877329ed28c9e4d8488db1";
+      sha256 = "1in6r6p5mbcdpgpvmsl6k5nm1nhp4wfxs3wfy2vhswhw1c7ja1dd";
     };
   };
 
@@ -684,12 +684,12 @@ let
 
   gitv = buildVimPluginFrom2Nix {
     pname = "gitv";
-    version = "2018-11-24";
+    version = "2019-01-04";
     src = fetchFromGitHub {
       owner = "gregsexton";
       repo = "gitv";
-      rev = "38daefcbb4375f79396c81860f077264fe9a3ae4";
-      sha256 = "19v1v1wb1shh50if1jgiqy4bvja1lv6zy1fald3c48zl9303x8gq";
+      rev = "e9486c2da297634dde7bc591b87fb8c0779b7789";
+      sha256 = "1gs98c3s744fn4kxnkk1knh6lxykvryjk7gmyi149kvc0sklfwqh";
     };
   };
 
@@ -761,12 +761,12 @@ let
 
   iceberg-vim = buildVimPluginFrom2Nix {
     pname = "iceberg-vim";
-    version = "2018-10-17";
+    version = "2019-01-04";
     src = fetchFromGitHub {
       owner = "cocopon";
       repo = "iceberg.vim";
-      rev = "0a18b0fbfdcdace35ee7ff4397ab6932d6dae1da";
-      sha256 = "1p5x8kzxs491c2naxqhmqwdk85p3b6qr1aini746qm9ks5afhcgn";
+      rev = "8b5ca0059c0f5f0bf0f78d7c5fbd3e83b7a5d5b6";
+      sha256 = "1522psnakmcsm781lpnq09i3ylrg0lj8kx3nb7xm4wi6m100zzlk";
     };
   };
 
@@ -960,12 +960,12 @@ let
 
   ncm2 = buildVimPluginFrom2Nix {
     pname = "ncm2";
-    version = "2018-12-27";
+    version = "2019-01-08";
     src = fetchFromGitHub {
       owner = "ncm2";
       repo = "ncm2";
-      rev = "ec1b0c917d1b2086bff1b67b86ff54cfaf4aadd0";
-      sha256 = "18nbr7d7y60l87q8rc4r85ngknbf1x5q5zmnxicxh6xrkl1hmf58";
+      rev = "b022eafc43a4811cc218a15d62e4fb6ffcb9e3e7";
+      sha256 = "1cih481kg7wkhq6kl2srsgcrqyy1ids4766v6hn2x5g6k0ipg03m";
     };
   };
 
@@ -1114,12 +1114,12 @@ let
 
   neomake = buildVimPluginFrom2Nix {
     pname = "neomake";
-    version = "2018-12-27";
+    version = "2019-01-08";
     src = fetchFromGitHub {
       owner = "benekastah";
       repo = "neomake";
-      rev = "dc894f78ea9466aae2281fec081fd76f6f19d0c8";
-      sha256 = "1j6k80p5s02xznkk8hd3d74mgwz9n3kyvrnaf4f43v392a23k70r";
+      rev = "7113111a2ec6e1b6e5b9acda0f0dcfaf025a5f5d";
+      sha256 = "0nnqkbjj0h6i48ga64ymyqdl39q0gk06jwh6g9n9s6392x0j8shr";
     };
   };
 
@@ -1499,12 +1499,12 @@ let
 
   rust-vim = buildVimPluginFrom2Nix {
     pname = "rust-vim";
-    version = "2018-12-23";
+    version = "2019-01-01";
     src = fetchFromGitHub {
       owner = "rust-lang";
       repo = "rust.vim";
-      rev = "c6312525ce948e603aec827fba8842a5dea92a9c";
-      sha256 = "11ki4zfnnizvdpymddxb7l1qmx1090xn5hiwhxifsrlg1c0dn3dp";
+      rev = "0c9409fb01a5f6142195517028092986bf2e66d5";
+      sha256 = "1dk2lfa1gay29y9mcrg50asfbbf6n4bqhjhls66yzfjn9bqvn0gx";
     };
   };
 
@@ -1675,12 +1675,12 @@ let
 
   targets-vim = buildVimPluginFrom2Nix {
     pname = "targets-vim";
-    version = "2018-12-21";
+    version = "2019-01-07";
     src = fetchFromGitHub {
       owner = "wellle";
       repo = "targets.vim";
-      rev = "55c9c40e47af660677725b68fcfe7e88d9985889";
-      sha256 = "0jywlb5yxkyxn6vrdd3vd7q522llr2jplcl9yf97v89x3kmwpbqy";
+      rev = "c2a8a2546aa5dc21445f033d28a04868f1465f48";
+      sha256 = "1xq0h7865mw5n76qrslxdsihfsdzdspbhgavjnxhzqzq368g2yqz";
     };
   };
 
@@ -1730,12 +1730,12 @@ let
 
   traces-vim = buildVimPluginFrom2Nix {
     pname = "traces-vim";
-    version = "2018-12-25";
+    version = "2019-01-04";
     src = fetchFromGitHub {
       owner = "markonm";
       repo = "traces.vim";
-      rev = "7fd6019cd817842ec45836c2cec575e3c21fedca";
-      sha256 = "19pdpipng98s7kypkflfaxkhcskrppyb6714xf7y86adi1d2vly1";
+      rev = "22c2a15651c2b77883947e5cdbfddc434da23288";
+      sha256 = "09gspl5vkcpwn10vdm07hs2p47m9zm7gfbyzs538xf6zk31hf08g";
     };
   };
 
@@ -2313,12 +2313,12 @@ let
 
   vim-dispatch = buildVimPluginFrom2Nix {
     pname = "vim-dispatch";
-    version = "2018-10-31";
+    version = "2019-01-03";
     src = fetchFromGitHub {
       owner = "tpope";
       repo = "vim-dispatch";
-      rev = "d4b8940fd1cd77fc6d300f003b18745a584295b2";
-      sha256 = "06g0xc55z9jpa5rl8c5af5apb8b2agahsxxzayl2vn763v9p1n6b";
+      rev = "9abd7cf09a5b00b3194a71f84e2911b280f30b1e";
+      sha256 = "0mmh3vl8z12i3klk8rnkrivm3d1g7x0jl4x2njscmqyzdpdrlp96";
     };
   };
 
@@ -2390,12 +2390,12 @@ let
 
   vim-elixir = buildVimPluginFrom2Nix {
     pname = "vim-elixir";
-    version = "2018-12-28";
+    version = "2018-12-31";
     src = fetchFromGitHub {
       owner = "elixir-lang";
       repo = "vim-elixir";
-      rev = "c1c3dca09f68970ee0fcb48d5022bc2de1a294a5";
-      sha256 = "0f77gljvfzfzgp9kdscv2f04wdysaflk3vknd1pdc5gkz0m77qiy";
+      rev = "e2be90dd910db0890edcfb08c0837e9da8e37439";
+      sha256 = "0r5fj6jl53adkllx9alpmah6f1qqkhy589n0l9sphsadr6rx8hr1";
     };
   };
 
@@ -2478,23 +2478,23 @@ let
 
   vim-fugitive = buildVimPluginFrom2Nix {
     pname = "vim-fugitive";
-    version = "2018-12-29";
+    version = "2019-01-07";
     src = fetchFromGitHub {
       owner = "tpope";
       repo = "vim-fugitive";
-      rev = "682b2acdac89dccbb3f4a449ac2d20283eb7c26a";
-      sha256 = "02hrlidpfqhrz60ddhfwdj2kh5w33b2sq8cw9icbdhqbr6z1w3bl";
+      rev = "bb466308282c3d3ef9007ecceb45db931f606ae7";
+      sha256 = "1ccc8jrxmj9nskgzby544hdb1ja2zk30s3mlwl37mx873nn615zh";
     };
   };
 
   vim-ghost = buildVimPluginFrom2Nix {
     pname = "vim-ghost";
-    version = "2018-12-30";
+    version = "2019-01-05";
     src = fetchFromGitHub {
       owner = "raghur";
       repo = "vim-ghost";
-      rev = "cc54b45b9bd9610d2fc2bdbc4c6c0ed215a50dbb";
-      sha256 = "1ri35acv3wysklz7ghazsn1lp440m4szzxqmzwyz03ybwshbyfaf";
+      rev = "156f393d9c45a5c9dd16f9316a9ad125da67c449";
+      sha256 = "0b21yamsfrljk3mfjql0gzsv5mv24qwbs551hxqsapgmrv7j2acg";
     };
   };
 
@@ -2522,12 +2522,12 @@ let
 
   vim-gitgutter = buildVimPluginFrom2Nix {
     pname = "vim-gitgutter";
-    version = "2018-12-15";
+    version = "2019-01-08";
     src = fetchFromGitHub {
       owner = "airblade";
       repo = "vim-gitgutter";
-      rev = "1d422b9f98194e38bc56e54192c9bc66d95c21f1";
-      sha256 = "1xv4brbhpxx23q2wklxxclzj9n1fi34m2rj0syf7ggp9fy7y50dk";
+      rev = "8d7a71ddd64ca2aca0e06fe6182e88197232defd";
+      sha256 = "0g1d8n80i3i2qc7bdfp3id7sil6np6cpyp2xnmyiv3kzyb5qf1zc";
     };
   };
 
@@ -2544,12 +2544,12 @@ let
 
   vim-go = buildVimPluginFrom2Nix {
     pname = "vim-go";
-    version = "2018-12-29";
+    version = "2019-01-05";
     src = fetchFromGitHub {
       owner = "fatih";
       repo = "vim-go";
-      rev = "cbdd072534c0b59dfa8c1d69c73b053364cc9cbd";
-      sha256 = "12sh9q52rp095la0ligvmij4s2bnzz8wk2hgwfwkhbfnla44ch7d";
+      rev = "8342cd4ffdadccfc30284088560939f4c1ab2789";
+      sha256 = "0cj9wxjxdj7rvvkcf65flmp8nl0s4a0iwhs5v0kvqj6v1nkdn6xs";
     };
   };
 
@@ -2764,12 +2764,12 @@ let
 
   vim-javacomplete2 = buildVimPluginFrom2Nix {
     pname = "vim-javacomplete2";
-    version = "2018-12-28";
+    version = "2019-01-07";
     src = fetchFromGitHub {
       owner = "artur-shaik";
       repo = "vim-javacomplete2";
-      rev = "5a4d405c9e23e0a295aa965d18bd0b36b06de600";
-      sha256 = "04clpab5zb0xk061i4i2yw91582ra12bnk1kkk2mmrldk1dr43xa";
+      rev = "8abca8da03c1459ca82d52f487c5ec6792e563e0";
+      sha256 = "1af824snhn537xgmkc9hbfp2ggzgfn9gadh9dm2x3s7d36qf9qqd";
     };
   };
 
@@ -3127,7 +3127,8 @@ let
   };
 
   vim-parinfer = buildVimPluginFrom2Nix {
-    name = "vim-parinfer-2018-08-31";
+    pname = "vim-parinfer";
+    version = "2018-08-31";
     src = fetchFromGitHub {
       owner = "bhurlow";
       repo = "vim-parinfer";
@@ -3303,12 +3304,12 @@ let
 
   vim-ruby = buildVimPluginFrom2Nix {
     pname = "vim-ruby";
-    version = "2018-12-11";
+    version = "2019-01-06";
     src = fetchFromGitHub {
       owner = "vim-ruby";
       repo = "vim-ruby";
-      rev = "0e57d862250bb4ce56e30e2c4e10781b8b1776ac";
-      sha256 = "18z6170nm1vz4hh52qgiqhj9p7ak3d363rxh0q9si4hc6w56agzx";
+      rev = "b3a4af9295184689896db1d168c9f02b96a0d883";
+      sha256 = "1zq4n9m7i7fcx9xv71b34lhs460frfkd9vsr54lnpaid1r6h9h63";
     };
   };
 
@@ -3424,12 +3425,12 @@ let
 
   vim-snippets = buildVimPluginFrom2Nix {
     pname = "vim-snippets";
-    version = "2018-12-14";
+    version = "2019-01-08";
     src = fetchFromGitHub {
       owner = "honza";
       repo = "vim-snippets";
-      rev = "a6090b9bffeec418ee7deaa31f90c4a8fd3b1170";
-      sha256 = "1f0jnsdn0zavpz5727683442c22mjgcnj1j5dkhaysrkdzn4qc64";
+      rev = "9ccd25a150663bfe6e5132ebeceb997a1b420c2a";
+      sha256 = "1plka5dlvjyjyybdzhc65b08i6p2iwpxw7jwy1cv27c8jpc9fgcn";
     };
   };
 
@@ -3523,12 +3524,12 @@ let
 
   vim-table-mode = buildVimPluginFrom2Nix {
     pname = "vim-table-mode";
-    version = "2018-10-21";
+    version = "2019-01-02";
     src = fetchFromGitHub {
       owner = "dhruvasagar";
       repo = "vim-table-mode";
-      rev = "130e835ff73ae16c5827fe37f1d1b09456c5f7dc";
-      sha256 = "1dlyszky76z8kj6vy4sfn5zkjdi12hwfn29g8adds04zbaxi61gg";
+      rev = "cdf33f680f3802de7a816922b6134c3d278ae93c";
+      sha256 = "1vc391h42qwaywpmg9ncqakliv9kmahmgihk7b5dqrj0ym7a8x36";
     };
   };
 
@@ -3556,12 +3557,12 @@ let
 
   vim-terraform = buildVimPluginFrom2Nix {
     pname = "vim-terraform";
-    version = "2018-12-25";
+    version = "2019-01-07";
     src = fetchFromGitHub {
       owner = "hashivim";
       repo = "vim-terraform";
-      rev = "259481e063e79392c25f293f8459462f942dd6f9";
-      sha256 = "0w3kwjd5ywnjkkc3cn765ra8mqqmxvk328b0d14b9hndyhs6v8gi";
+      rev = "d8c5580b41875972ce849c097cb73c8161f79cbc";
+      sha256 = "14aw8n885ygw07ibfb6wdqap76s5xrwwxm1lcahx40m45gyp43la";
     };
   };
 
@@ -3644,12 +3645,12 @@ let
 
   vim-unimpaired = buildVimPluginFrom2Nix {
     pname = "vim-unimpaired";
-    version = "2018-12-20";
+    version = "2018-12-30";
     src = fetchFromGitHub {
       owner = "tpope";
       repo = "vim-unimpaired";
-      rev = "9da253e92ca8444be9f67a5b0086c9213b8772e9";
-      sha256 = "0s5jvc618nncsc4dzgr30nf2xfm71jpdsxq90gnxm1730fyln8f3";
+      rev = "b3f0f752d7563d24753b23698d073632267af3d1";
+      sha256 = "01s4fb4yj960qjdrakyw3v08jrsajqidx8335c1z9c9j1736svj8";
     };
   };
 
@@ -3809,12 +3810,12 @@ let
 
   vimtex = buildVimPluginFrom2Nix {
     pname = "vimtex";
-    version = "2018-12-28";
+    version = "2019-01-01";
     src = fetchFromGitHub {
       owner = "lervag";
       repo = "vimtex";
-      rev = "2433268711e72735700687f2d4aa785305c9d025";
-      sha256 = "1zppdlaj9sbq4qhxmydw38pzajyddl2g319zyzbi4a0g1p4b2hqf";
+      rev = "cf6ac500f45d7cce4a52d6bdb4ecbec811922fbc";
+      sha256 = "0x2gksvcix1wxfkr8nb5263f6vdsrrvxcli89xw4dn5wm0cjqbji";
     };
   };
 
@@ -3864,12 +3865,12 @@ let
 
   wal-vim = buildVimPluginFrom2Nix {
     pname = "wal-vim";
-    version = "2018-06-04";
+    version = "2019-01-04";
     src = fetchFromGitHub {
       owner = "dylanaraps";
       repo = "wal.vim";
-      rev = "fb6ce53632f93c31cad66398636bfb383ad64d52";
-      sha256 = "1f0rpaff7q9xswc1p5pmwzmhb70s4q148dj2apg98d4qywa9j8ah";
+      rev = "64ac52e606a17f7ccf0e185d8e39f78043b34be0";
+      sha256 = "1ji7c61lbz9sv62kq9digb6v6nvmw53bl23gcwc5131nz7sf2gpv";
     };
   };
 
@@ -3953,12 +3954,12 @@ let
 
   youcompleteme = buildVimPluginFrom2Nix {
     pname = "youcompleteme";
-    version = "2018-12-28";
+    version = "2019-01-05";
     src = fetchFromGitHub {
       owner = "valloric";
       repo = "youcompleteme";
-      rev = "c209cdbbfcc90c9ab8fa078beb2fe668743b4d0e";
-      sha256 = "0gq66mcrz4xrn3x6mccgm08gz3cjgb99649548wz8rs5nafvid6r";
+      rev = "ccc06c2c423e7ee7008f7439ff99c604d474cec1";
+      sha256 = "0b7n2fv49vr1jw9x6nf30f77gg6pm5a3wj8zq98wsknkjq40bqrm";
       fetchSubmodules = true;
     };
   };
@@ -3998,12 +3999,12 @@ let
 
   zig-vim = buildVimPluginFrom2Nix {
     pname = "zig-vim";
-    version = "2018-12-12";
+    version = "2019-01-02";
     src = fetchFromGitHub {
       owner = "zig-lang";
       repo = "zig.vim";
-      rev = "c24d058fef53601b1381d80243bffcb356815e31";
-      sha256 = "1nsji87vbz5rpl25rysy4np7zdwyqzv6qh8g15pvll0jqmsd5z0v";
+      rev = "6e8b24f97152952e89979eb2638dd0963b3a1567";
+      sha256 = "0y5f6lbkizspab35dym3f634b24vjfda8zi09ayvy9bi8g0zmmx3";
     };
   };
 
