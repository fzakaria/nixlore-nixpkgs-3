From: "adisbladis" <adis@blad.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] firefox-devedition-bin: 58.0b2 -> 58.0b4
Date: Thu, 16 Nov 2017 02:41:30 +0000
Message-ID: <31727.patch.c2ec4eda8ea2@nixpkgs.nixlore.dev>
In-Reply-To: <31727@nixpkgs.nixlore.dev>
References: <31727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31727/commits/c2ec4eda8ea2306760883e487f5447531395b919
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../firefox-bin/devedition_sources.nix        | 770 +++++++++---------
 1 file changed, 385 insertions(+), 385 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox-bin/devedition_sources.nix b/pkgs/applications/networking/browsers/firefox-bin/devedition_sources.nix
index 2f3e8c40a3e5..d1608223402a 100644
--- a/pkgs/applications/networking/browsers/firefox-bin/devedition_sources.nix
+++ b/pkgs/applications/networking/browsers/firefox-bin/devedition_sources.nix
@@ -1,965 +1,965 @@
 {
-  version = "58.0b2";
+  version = "58.0b4";
   sources = [
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/ach/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/ach/firefox-58.0b4.tar.bz2";
       locale = "ach";
       arch = "linux-x86_64";
-      sha512 = "6ffa1c861a68b6bd7e65b0883c734baa1161c3ff827cff2fabd2e38b5de64bf973034f40958471c12fbaec806978a74b3e2a5a4c2e23caf87dbe747cf75d0a1a";
+      sha512 = "12c706f49e1f8ceb42a3e3743af7d2765ba3b415e1e9ec35d262f4b3e5f92efc33eab27fe6a6b8006ac2e22223155948f51434817bab5204cc604db4de4daa3d";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/af/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/af/firefox-58.0b4.tar.bz2";
       locale = "af";
       arch = "linux-x86_64";
-      sha512 = "4bf2e416ff864e6062a76c14d70d60da9c3c3261b2d401e4e0cb1abdec77f0c21878b36b863f3d11316e6114e358af200b762c4f1c7cb7cc84cb12c8c95d240e";
+      sha512 = "51a3eadcbc0d1438c46f1b029ff2683d89aea30b5179c18e3c8c7921064fbbdccbcbb0c10cba7c60abd3f09d3d3759d4f2cdecc2756b3fc303316fccc971027d";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/an/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/an/firefox-58.0b4.tar.bz2";
       locale = "an";
       arch = "linux-x86_64";
-      sha512 = "d1136b831820dd7f9bcd2d5d20d68ba66bdccc610bc9d26b59937b2ba017fff7fa1be1d616ff5586e136a16d1a2023255eb430d78ab7c97f35bad2b6172056b9";
+      sha512 = "b623b1fdeed92763100056b4082bc2e57bccb8dfec9755b650e2e411b61ef3565dbc2603a61a4fd0af95986e7db6be37b265571ed51c1aabc136d1ffd8dcc012";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/ar/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/ar/firefox-58.0b4.tar.bz2";
       locale = "ar";
       arch = "linux-x86_64";
-      sha512 = "ab9dc901df22fe84d01cfbc7b251ffb50eea784c2cff1a38c404b75ac58349f312ca7b602c107ea8b08bab7dee292b99ca33d3651fe43479357b57ef2d36a07f";
+      sha512 = "f85f76917445912a4d3ca23a35d8d941e4bd42a3bc77900872a0a1385ff1bda0e9d3947aa0a7d5a0b14ac6c766e3f2992e8cc1ebd8b7911a5baf7b243594f129";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/as/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/as/firefox-58.0b4.tar.bz2";
       locale = "as";
       arch = "linux-x86_64";
-      sha512 = "f7af5fc1e80cbca6227266c5f7945c665499f5be36436e7135721d67efcfb3d2b101e1749c03101ef491c231f96cc746a6bbae25fc5818f1790d61f59e4fdf2c";
+      sha512 = "67abe9e009ab63cf608b2b40e55250d9ecb4dee163d1980d333e7eca6d606769e035f7f248949951301ad7b93b5a7f7ff261b7167078432b916815ef11dddba7";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/ast/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/ast/firefox-58.0b4.tar.bz2";
       locale = "ast";
       arch = "linux-x86_64";
-      sha512 = "ac9fe13f073358dd71f81583e6d831617be46b65781da099fac48db37a942c31bfad3b72422ef8a14e65c5de28939cdfbb1c580f3db5cdd54819a0da0257e151";
+      sha512 = "2fbc86b335da6effeb9e799069f24da26858514b84c52ee53f34fbb756f485f307d9c3111434d4e88467997f5254d9640084bdd658e79843dc26340ce232fe2e";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/az/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/az/firefox-58.0b4.tar.bz2";
       locale = "az";
       arch = "linux-x86_64";
-      sha512 = "05e30463e29723157815f91c02f7d6e323fad0443d59ef9b6abe2110998170894aa95467d5f05f78daa43fdf05f3e72af5c9656134529aadc9cf165b201acbe1";
+      sha512 = "bb8b8ac67e386e14da7c265cfa71b31814104fdcba48be8431748d418cb357e8660193138f6581972c1e643da2c8e6de752b45e08327f4e8f5e25b5c3019ac9b";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/be/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/be/firefox-58.0b4.tar.bz2";
       locale = "be";
       arch = "linux-x86_64";
-      sha512 = "5aeac6d316409651180bb00de74ceb48bf8bffeb027491c1d42830390aa11d64d13e6748a6bd5519c5132d902e0bdb06dab35ae76d6ecf2a8e769503587c7660";
+      sha512 = "a7126300e8ed61b7d19789995775760f13ca87d4230bba572c76848234909343feae375486d892532686633381a99757e58b4bed0301d6c534763230c0c0d855";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/bg/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/bg/firefox-58.0b4.tar.bz2";
       locale = "bg";
       arch = "linux-x86_64";
-      sha512 = "6cce86d49c53498611c85505b5996c6db92b5a5aca9319b18ea0e5ab19dee2842cc4ca036ccd9b1bb7131aa539e38037c0363281e170182ad81e59141150f20f";
+      sha512 = "d950b506cf4e79bf7b1e8d836a83419f4d45fbaad1d6b9a8c6b9ed3a36ff28b21e991e979dfac24b758722eaf49f416e614f783ad18397c4698525a44ffeac65";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/bn-BD/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/bn-BD/firefox-58.0b4.tar.bz2";
       locale = "bn-BD";
       arch = "linux-x86_64";
-      sha512 = "b177f5531f887bea5a8b47da45a4ec1477a9adfe48de02ede1aa49761fedaff4ab06603ea004ccfc0991e9598982077dc2f30945e1042ad8098d8cd6eed7fa41";
+      sha512 = "2becb1b32a9e7ff6ab0935b63b12c48c92f28bd8d4ac278747fc5e03f0e35a7c524785c820e4d4de0919376e7354e9a2e8bbc7b07efaf0ffc7ae99f048d2c7e3";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/bn-IN/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/bn-IN/firefox-58.0b4.tar.bz2";
       locale = "bn-IN";
       arch = "linux-x86_64";
-      sha512 = "5475cc9261e666aa11915f70599a281dc5bbba7a88527646fc932b6272b70a936186077254d147c68bec28fee4f79859567256c327043ffa5504feedc76e3eb9";
+      sha512 = "3a7f20adbf56af09459d62e2e62730bf219d8494687578b8d7527f438131c6ba47860d2a39e0c0153a68a2b55e5fb5caed5bcf3284b73d88f7df3262cbd836d8";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/br/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/br/firefox-58.0b4.tar.bz2";
       locale = "br";
       arch = "linux-x86_64";
-      sha512 = "ace1027ea7d5115ce7654a8b12609c4c78da5a6dbf8a08544d467d4a8766f39df557659c9c54fd2ee613c403ac523cf4fa8fe241544112e7c7999c572f45d656";
+      sha512 = "74cd6d6d5fac845d1a65e2a8ff97dfc0213e652efa8efc65e589af1ae8223170dad375a2d0ef539eba4172aa55de43311024db947a7b66f2b3d77b87dd1c8d05";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/bs/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/bs/firefox-58.0b4.tar.bz2";
       locale = "bs";
       arch = "linux-x86_64";
-      sha512 = "d8256bcaca634f53c60fa8fc4189c68fc14dc1aa7941beeb28692f76e4ed62465290fb0234236a684ac489634f71577dfd5d5e613d710f1e191cb3021b2971a0";
+      sha512 = "9eccaec22a7bbb8517a54b2d3980043ccd1482f438cfbabacc4b24b621ed8255682ce75b9acba2f018be380349b391c7fa1578a87e2ee1afe7c9b5e065c2318e";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/ca/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/ca/firefox-58.0b4.tar.bz2";
       locale = "ca";
       arch = "linux-x86_64";
-      sha512 = "0fee3a02c437015679460682325c7fadb211bd5d4a3f5f1ee04c978eefb0694ccae7b840801a9453f8ca0d383079fc0481cc157741281ba09be32a1012ceb2d0";
+      sha512 = "eabb86a1683068afd6cd9210f267c0edac8f1f9ff373ea3263117e331e3ecb7a02b0660afa166acaac6cafd251c556071c4bd06c06a7ff8c7362450a92ff23d6";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/cak/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/cak/firefox-58.0b4.tar.bz2";
       locale = "cak";
       arch = "linux-x86_64";
-      sha512 = "ece5f44da4de5370701ca57f6d3bfa68df19568ef07ad515a2937a49b77e63ab9752ac9d31b1da837e914ccf9805528e7727e04765cb77909e33c576358c6912";
+      sha512 = "add75351a711c0ff7e70ce89a6b70a6760635bec76354dd0ce1d544be64dd099f41cda1f9d47f2ed6260667ceb548142e2aca2bca487f86457b81a45e7c9a25e";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/cs/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/cs/firefox-58.0b4.tar.bz2";
       locale = "cs";
       arch = "linux-x86_64";
-      sha512 = "48fea82e0062a91b89e868c0f3baef3869987b9465314d40f9df109b573c24d826bd87a474e81d43b5aa9dd02cc1968f438c4c93924c06ddc133dcca592ab095";
+      sha512 = "4d6a4b6419bf135a4fdb0c07c24f761042274d4cd10d79e8346e93e1a3ac35798becb179942a7844a41ae5a81baf5625558a39a1c28b6cedd9a7a887d8207518";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/cy/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/cy/firefox-58.0b4.tar.bz2";
       locale = "cy";
       arch = "linux-x86_64";
-      sha512 = "15cf8a4ee6016f4dc81cc1a4287ec1b7d26fe8eab613087bb3b95c7feac4adf89fc25777961682e5f85a158a5c1afe3d41d8c5bdc455a0ce0739c59885d0a2ee";
+      sha512 = "634a03d7d6fea90b44c6b40a6107f736caba7b361e26d99a44016938407a098b69fb22eb3af667ee5e3e19d87869e86f6fb75a9bd0130b4d92cb78390de871e2";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/da/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/da/firefox-58.0b4.tar.bz2";
       locale = "da";
       arch = "linux-x86_64";
-      sha512 = "7e66d426d4837999faef4f8259c30720a39448b81ccaced2698be4051311cd7b7fec08eb0ebd738af7bef3474ad4059e2e90e9c8d12d829c8cbe7d758296343d";
+      sha512 = "6af2548dae21469b5d2a71e4ba0d4106b15ebb643770c9218c5f1849feca0d15695130b446eb932e35e4e4c25415fd91208245463999c93c02933e82433d6b7e";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/de/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/de/firefox-58.0b4.tar.bz2";
       locale = "de";
       arch = "linux-x86_64";
-      sha512 = "cda87407ecd86d825dcc15dfea4c1dd2f56d3bcaa6af2cbdbb8b209ea280c60dbb72b68db71f84e94783f7c263ad4dec503603b650411c72b38c1a5a470deefa";
+      sha512 = "0ab7571bf83a3c6d83cea49f791f1305f8bc7e72c6492f5f11f1d6e548f957432a317aa3c64132f116f61ba14f2fa885856d9d7f508d55a9a9e64cd0bdc69737";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/dsb/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/dsb/firefox-58.0b4.tar.bz2";
       locale = "dsb";
       arch = "linux-x86_64";
-      sha512 = "db9da2c7397d64d1d5944f6dab29b29325b6773f85af1a4d5e87d06dcc580cc1157b4f7092e7fd9bde250f332d26983b7ac2c7662b240f4e97f2ee1404ad4b1d";
+      sha512 = "deefd43855bfa91f696d7ab7ff1a9cd3403d0a26ef6b575155066424f27fb6b6d3a69213002862a2fa08c2d2e8b59d3a522509ad458fc62490efda0d8806c587";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/el/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/el/firefox-58.0b4.tar.bz2";
       locale = "el";
       arch = "linux-x86_64";
-      sha512 = "51c02952a6a1f94f25dae1de9138a9a39203eec9b02c3f90084e319f8e3e17c436937dc5525709229db22a27de5f79abc1cdd8502631b6ba280770d91151d5d5";
+      sha512 = "28108b7016701976c5a4fb7a907874664b0de36e7b2c4b4a2d28294c5f24f1ac63815034488668e8ae452ae6928f78fc0829f0f59acc74926f2d54b3d5eeee3e";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/en-GB/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/en-GB/firefox-58.0b4.tar.bz2";
       locale = "en-GB";
       arch = "linux-x86_64";
-      sha512 = "b5925d08497647afb8f6cb6bfe5ea5fd899e55ed77f3709ae007e2359d1b7c38fd5e7cedc56f12d68e660b5d9f10c56bd65cccb92a645d25cc617f188da88a65";
+      sha512 = "fa62a97849db379a5a50a4f196b070970257bdc348829b0c4e037a325c586019f8c0da0aa570cc0e3faa16804d71779dd3a875cf2d5e486cc8d9c321694a69ec";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/en-US/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/en-US/firefox-58.0b4.tar.bz2";
       locale = "en-US";
       arch = "linux-x86_64";
-      sha512 = "b40a42713892b760d659c4fe5ca002b8ccb5309319b57d89b5f9af37c84a021ad67601f5c7f5b02a445dec7a00d671a28df6ab701775f59b1a7be7dda93d673e";
+      sha512 = "e5456d4d7e7cbada59f0a0ebe6c074a52e370b5543065813336f64e17f99e392199e2bb3086ef2b15bfeb284ff9d4d7c8acc0eb232e02de6255cf766a9305a6a";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/en-ZA/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/en-ZA/firefox-58.0b4.tar.bz2";
       locale = "en-ZA";
       arch = "linux-x86_64";
-      sha512 = "1765b79663475ff97dacaf441cf127256be5097205f52f3ecd5648b5d15087a9e43fc97e165cec714d452a3c802d798b89650eb3e9b33c00e739a1ca2684dfd2";
+      sha512 = "7059796bc20183429b61d56dc1fb93a215810dfa8d3db1ca5ba11b6b740ffb08000e498464a7fc90d93a7d6ced7f16d4a5a70f96631a1be723f06907b2d572fc";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/eo/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/eo/firefox-58.0b4.tar.bz2";
       locale = "eo";
       arch = "linux-x86_64";
-      sha512 = "e1d30c41b6ba56604539a5b527effd16c7a40f85691fafc04d8e006f2d09c9531f70f5e3305aea8eff8840487acd87657a0aae66a3275d5b64ce84ee151ba3e8";
+      sha512 = "36f4add781b847e27619f389b9266c676c68dc03adad36b1d37f1f49df12437a6c76f3ba6c5cf6eb5d63e890c914b4a2089d5b25a713c60a7a3ab4b5299d5764";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/es-AR/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/es-AR/firefox-58.0b4.tar.bz2";
       locale = "es-AR";
       arch = "linux-x86_64";
-      sha512 = "6830e829c86a4860a3ae461e16d4d63feeb141cdf65fdeb29c4cdd4e4fbd1887a5425b81eae9a34a28d750fbe27e70f065acd70d0cffa6c9d1cfede023e43f07";
+      sha512 = "599ca348058d31d4b2ca9bb4813b14514e849ef088152514a2355a8d1350b785a5b3508e6d6508e4264aafd281003e3875e7fddf5512f2fb87985d0bc37be53b";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/es-CL/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/es-CL/firefox-58.0b4.tar.bz2";
       locale = "es-CL";
       arch = "linux-x86_64";
-      sha512 = "ea55c8fda45368ab7adc12891c3cc19d27124e8740ccbcda6b2b7edecd3310dfe068344f856d97b5c8cff066427dd21baf2d242397ef249a7590d01989be274b";
+      sha512 = "a1b6ea4d173e7860917e48c5b9e993ebbe97782ec4589c3a7802b0968ea03b42dc10d1a3e7195fe4daa7fd810f8a7453db2225572ae3bb65a240ccd8e297154b";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/es-ES/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/es-ES/firefox-58.0b4.tar.bz2";
       locale = "es-ES";
       arch = "linux-x86_64";
-      sha512 = "ba2776ad1a474183d828fc73c4a3e3f8036159c8ba08ea8b6bcfe562aac0808adc015c94f4375dab850fa61df6ce94d6bb684e028db07385486ecc2964f9834e";
+      sha512 = "7907e0725ddb617bb013b66d9ef9785fe660e186b6a67b511d5987e8216678906adf8e32f806b1f0e684d6eca05566da61269ffd547bc82ad3fd6f38cde8dc36";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/es-MX/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/es-MX/firefox-58.0b4.tar.bz2";
       locale = "es-MX";
       arch = "linux-x86_64";
-      sha512 = "14b755e01ce982a3aacab5cc70c086c877f16df8b46e46aca46faf0950eeab61e2cbc90de0f9dc452c6f27f8e4367e4fd70209491721c04a88af9fe8edf92b10";
+      sha512 = "090828c4435093b12cb380fef61ac1e404dbf3c709460250ac180f1e4fcc64bcbdaffa766d5fe8f6096a3065abdb3e1864c2c30098792e4e355765aa91201333";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/et/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/et/firefox-58.0b4.tar.bz2";
       locale = "et";
       arch = "linux-x86_64";
-      sha512 = "d211c2958e9927c2852801331ced3986a5a9f75b9fe3d734a5b380e807a6f91e3c328c48817e21b43ca2b6fc48986f80f5d5f3cf4c0bd03257c046b5a930c985";
+      sha512 = "de441b4a721ea64a551c0988366172d6cee3433bd40731aa8b040c9fff0fa7d81c95f1355d0e2a355da5abc02eb1d0d79faffc1abc35aaf1368b97a5f2078543";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/eu/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/eu/firefox-58.0b4.tar.bz2";
       locale = "eu";
       arch = "linux-x86_64";
-      sha512 = "d9f53b988a86a48df41a691742975096343a3b4905e5ae78ec9bfe5580ff71cc56457fbfad2fa8512d3a3124989532f21caddfb920d886c6891b2a1d82e26b6f";
+      sha512 = "9dbdb6dd933bdfaae4774898ec7ae401075e03256a9211b538c2adb6b95481b9c01c9abefa511ea84c2d05164bc27204f162bcd38891bce9bec957ed99dfaca7";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/fa/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/fa/firefox-58.0b4.tar.bz2";
       locale = "fa";
       arch = "linux-x86_64";
-      sha512 = "43ad5afa9cca9944203c33ef053bc86cc36e50497992ecbb7959edce25d54d588b736f56684af04fba8f10750b450a613ca4008715ec5edc2cc70d31a5288296";
+      sha512 = "5ca5d968dc065bc96e5c15bc5b3969e345d63372122c6e246279dd28b66a295187579bc07b14005bb782faee2140d70820fc106de589ca6532d6a9b35a7a8327";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/ff/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/ff/firefox-58.0b4.tar.bz2";
       locale = "ff";
       arch = "linux-x86_64";
-      sha512 = "64a11c61a3104e5fa06c802e25ebb293e9fbe58b3d4af50a36a9919d213d75ecb1e1aff8d164f111398b0e4efb46a2574d05f23f39ffe845729e0fe18ec27720";
+      sha512 = "7f24bc284ae6bbb18fab0ce07a709c838f7ddfaf4f5b179ba7368d851b5a7f64427ddc218d1bd00fe5daabf66c96499ce68c5d76a3a98233228d796dbc6b3da9";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/fi/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/fi/firefox-58.0b4.tar.bz2";
       locale = "fi";
       arch = "linux-x86_64";
-      sha512 = "0c739ae31197dc3c9c10a40ee97eb4bd623ac3551f67bd2dd0527a4e6efabb47bab6c31c15925925d5670611b82de921e0d068491819b9a580c8062cd0a794cb";
+      sha512 = "d029e5d281e2a0d0447c7953c17f576ffe118cdc66e3087903a02e97b2cfc2f115f15338cdb4d86a7daa13eb959ceca92026bec2c1eb36128b92fe32c65f171c";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/fr/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/fr/firefox-58.0b4.tar.bz2";
       locale = "fr";
       arch = "linux-x86_64";
-      sha512 = "7fa98e4e5fd8174043d6d85ee63aa22130a9191dabd40ad8935f233559eeb2dc46bdf27047975251f4d843770f900eb1756161e2d5dfd91e95c4b03b0841af82";
+      sha512 = "6791b1a8327e063edc2db5463b337dedf41a5136c2c948ff9becc6422412ca9b7ebbd31925b14ad95c2e876b8524b6dc4b9ac58d6bb65fcc816cd37400a2a640";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/fy-NL/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/fy-NL/firefox-58.0b4.tar.bz2";
       locale = "fy-NL";
       arch = "linux-x86_64";
-      sha512 = "412827dd52dc04d0a342bc0ae0871108264048b13f3476af0295b9304efea3eb24719b5ed034407dd25f7d7faef635ed08056b12de78d6fb1ec0a30acc1a1392";
+      sha512 = "94a4fe6d2d88ff518d567df318f04ae2d00b8545996ba21df495a5f502ba414c9d9836d6f637639b1f1d65e7cc1569c6eb20766549602629a96b2d594661f774";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/ga-IE/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/ga-IE/firefox-58.0b4.tar.bz2";
       locale = "ga-IE";
       arch = "linux-x86_64";
-      sha512 = "02272dfcf04b9ee4bf6ea5f1b03f59892526e0df14cab0dfa1b090678e9ea45a76962bbbb35ab5ee13a6bc919bb5849d5e401f8157f0e5119c265a53759177d4";
+      sha512 = "e070728d83817d195fcbcc69a2bd10905c40d70a52a58534d34616940d7d08d322d6d9f540e02d17a4d23859aea79bb027fb590b451d6e7b73a105de11365c34";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/gd/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/gd/firefox-58.0b4.tar.bz2";
       locale = "gd";
       arch = "linux-x86_64";
-      sha512 = "64a89548064d36cbca0a0572319e979a565470b4cc63aef5005f520e58f37e7a54e7ab5380ee5e0947d1a1b051825a5fe223a8ad5cfc833636ae9f9653b33779";
+      sha512 = "bc98fff2d20f4bd571ff568a67842763498586d6c51c859999d5d4490b2ce2f2e97401d096a518177e5c00cd2ee2c27ba213e992abc49cf9bd93eab0ac82baa8";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/gl/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/gl/firefox-58.0b4.tar.bz2";
       locale = "gl";
       arch = "linux-x86_64";
-      sha512 = "b69ab34709258444c957dc55f55bfcfe5965b31e984fb911d2fb8b8499a62044c5d24e68e93880454b09888f68e3e80c68c0e37a424de53786fcbe1ea8142ab0";
+      sha512 = "14516b4cb12666224237adc73bcfb51991dbb6ba9f088cc633a9464e461c970a06d863392a4b12958ea46a25716935f42625167185b9db74aaf9bcef246da9ef";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/gn/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/gn/firefox-58.0b4.tar.bz2";
       locale = "gn";
       arch = "linux-x86_64";
-      sha512 = "25f3c7753bfe47a5198e770def91596f904f5b4de0658ee49c2209afbcf53fda35c8058465ae21876aa733daf35bf58c14f464f2e125996e27952759671cf351";
+      sha512 = "26b343751eda198c5e42f95cac91e20a3977dbf3e7a2b322b4715b6233f11d7c42f491bed5df196e10438687b52f3c4fcad02001ec78befa7fe5f5aba2f06bc9";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/gu-IN/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/gu-IN/firefox-58.0b4.tar.bz2";
       locale = "gu-IN";
       arch = "linux-x86_64";
-      sha512 = "f20a7cf31dca9f635b96b5a95b24fef039f3a856e64a34b681d75e19e1f997bf41f7a8a49163ec1a63ea2d2a500eba174a3e8f5c931e4b7b9ec0857c908c5aca";
+      sha512 = "a409cfc5f2d8f3a429b814a1210d09720b2e8aecbd1ebf2b943df3d49b1c6a27a2cf2d199083a8ee8c2a8a9b904d5437f6f5a16cb86608d56b2dd7d99ad86a17";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/he/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/he/firefox-58.0b4.tar.bz2";
       locale = "he";
       arch = "linux-x86_64";
-      sha512 = "c2de1b8b8cd2af04efb78b432b865df564fdb70e41b3ae7ee17bd66f438bd8ae60b49774265ae9efc3e5e17d8ff947f50de4872e6004e497b3ad073c096d5110";
+      sha512 = "26ec6a72bdd94a2ae5c1aa2f391d969921ea377facb8b0a000e0250b9cece284256d69cfcfad1fbc7c156671f35425b7ac2bffe66c09e5e4fedd2fa4c4a03298";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/hi-IN/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/hi-IN/firefox-58.0b4.tar.bz2";
       locale = "hi-IN";
       arch = "linux-x86_64";
-      sha512 = "9f513d17bc01dd34b1a07939d8d4858b5c525d99a0bab1eb7ed5f205de3442e3f9dea90e5bf2a7743f6b624757dd3b182ad976d5b32771e99b8c62b016aab594";
+      sha512 = "9f33e77fd541ea8c5b768236556e5b21537a7a6902c032b4fa0412bff9c9cb508dd2d99cb84fb46b8001cc6cc84f63cfafa7cb9d732ce2622439854b743017a4";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/hr/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/hr/firefox-58.0b4.tar.bz2";
       locale = "hr";
       arch = "linux-x86_64";
-      sha512 = "0f43806af6aca2980e358fb7bb39b2970d9d7c32175ff9dd4a3af5765866fb68a1e4a5ea7071aaaeef4a70b502c5df86dd88e9a4fb5e6db00f5e11f9d99b324e";
+      sha512 = "9e9ed05ecb888c2ba8e98c53917af76c18f7af06cfb0b1f51a6b95a563d6b2bcdc3a3a5cce38f30306e8b3676d37a0a54215bb36d1acc20991df44c124af9826";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/hsb/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/hsb/firefox-58.0b4.tar.bz2";
       locale = "hsb";
       arch = "linux-x86_64";
-      sha512 = "4397b1ff3a113f7591ea8c2211fb7b15edc3af9d2d8883a720eb68d5f19024488262818795d9f14b67c91649337e8884ea12d6dff6fcd0650c31d2f917cef493";
+      sha512 = "719080c0c5d8eea575325944c40e45de9965694a6dbdd600050033197d408b4edfa5c019965b86729259cf8b811e400912638ff05086b140739306619f46a3a4";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/hu/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/hu/firefox-58.0b4.tar.bz2";
       locale = "hu";
       arch = "linux-x86_64";
-      sha512 = "d7dd0be61fe7ac795817b7e2eca9f9ce1c312e49e851e068b410fb9076fb83bfb82928eaf7e1bb11f7647890a0b74dd16b93ede8e8672f7a70e9d0482a859646";
+      sha512 = "a082ec2ac4e89027896bc9bb4ab7d70090cba771f74bdf3d7eaf9e54af501df4f19fde12ae1b5ad6269b0f275a15e48fc889eb572615620c86c0db885077562f";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/hy-AM/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/hy-AM/firefox-58.0b4.tar.bz2";
       locale = "hy-AM";
       arch = "linux-x86_64";
-      sha512 = "a924053e4df4b5e036dd25e3f663239bce6e6879e0cd0060fe62a5f06c573bfbd25ded2be37940c14a13c493ff421127245dea88ef183ca9f496bc8a89d1eeb9";
+      sha512 = "752cfbfbd92448bd786bda38fcdcdc2767e37c8885be5f82abec19f53f2deb0b53d51ab21f9d51fe9e9fae2a477f064c4ebaf07bac9c41b5912fa0a93733d2f6";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/id/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/id/firefox-58.0b4.tar.bz2";
       locale = "id";
       arch = "linux-x86_64";
-      sha512 = "cd83da2536a067120783df1a5a04ef3e16aa87a47fbfc4c50d0009983652506e10688f05e2da66034051fbe8518754e025489b29e013cb07b9829dfb2c70cff6";
+      sha512 = "fcf57fb6ab67bf88c2b6434d68b9d19d91423864b71c719abd0f7cbdd1b51f6fb9ee83834297998b22655be4671bef3c407a666e369c7c27688aa67e75a3bf6f";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/is/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/is/firefox-58.0b4.tar.bz2";
       locale = "is";
       arch = "linux-x86_64";
-      sha512 = "87e6c6111b9a30de82235201e9d341cf2ceed3d4599d94815d807edb252dea937d7870cfd229d7fb47af8c822201567f3ab990b15731f9fef243edbbb5ff918c";
+      sha512 = "92f8e38f2dc1e98ab9e6fb0299333620c59a150f0404b5495d5dd7710e0f094f5a31ff6d34b0b91b8d126f5230cad37fe1b971b068d685f2e6edb05e3d2a565a";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/it/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/it/firefox-58.0b4.tar.bz2";
       locale = "it";
       arch = "linux-x86_64";
-      sha512 = "bfded5c6a7aabd2120cc56c756d900b2b71766d4ea6cc6c5cc9905ec14068cc98f10a8ee54862f8223b6d7ae43b09346dae87e5b146df8bae1a63dc84686ec69";
+      sha512 = "acdaa6d72ce4019740ca3c1a9fa9ba4166aadf7381e28ca1b740a31e02583e989fcb9af38e8edbd3fd37f66823425fcf1ceb628be3df0e5e4b5996b7e0021ca5";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/ja/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/ja/firefox-58.0b4.tar.bz2";
       locale = "ja";
       arch = "linux-x86_64";
-      sha512 = "e74df1de9adccd46ac36675084a16c7d07bfa48025802ef3c932b291bba76955de14f52282bf2cce2d69a355393e97aea946cbd3314c5cc97e699afa610c2afe";
+      sha512 = "b9732cf341f4bf35f338234130a1f817238a037f53ea663c2d62a24850bd0fcca0f55fcea852f073898d700125815ad497498868c38fded892195788d621be8d";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/ka/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/ka/firefox-58.0b4.tar.bz2";
       locale = "ka";
       arch = "linux-x86_64";
-      sha512 = "fd729433c08e2c569e0c72859d38f70fd62293b5f1a97bb41ee01950845c4480c6f48e80cec6ffd9fd81d34e357d2fbfd67515a44c9db02acd5f79acb55886f7";
+      sha512 = "c971a34a40d2de470463507941347f7b7c6089f296e499a96b886e513b6d1729cfd377795bc6f18ef4e15c53b121e3b0852592fa7814e2bff813e7cbd3afaec1";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/kab/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/kab/firefox-58.0b4.tar.bz2";
       locale = "kab";
       arch = "linux-x86_64";
-      sha512 = "edb999b2b27885422defea989e41c845b0f7a50d47e4f6e7ff2690fae9b911b9c0dd93e40a7420b1920790b5443800990836999e3044457acddb55781fb8a7a7";
+      sha512 = "e44f2d29304940e841df758fabd21df64047e0361d003966915cd9529fa2086d5d1b91c7ce9961f3e10f41059f5d74558bf4aaf6898ece89959bfe7525cf7ab5";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/kk/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/kk/firefox-58.0b4.tar.bz2";
       locale = "kk";
       arch = "linux-x86_64";
-      sha512 = "21eba1ee7a9fa51cb9967ecb4250fa305e3e516d0d69285a90b1ccecda6add2793fa035ef434626f4d9620374e91f1db4d8489a1454e4d611a529e693e46d09b";
+      sha512 = "f9fd4152036355cc70bc2a2b114aff214f94d6e997b40f97a09d5bebe935df47f4c0cf0a495e4fbd43c5059f0442b3e2a7c768de13c6d30749e8ac8279798a67";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/km/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/km/firefox-58.0b4.tar.bz2";
       locale = "km";
       arch = "linux-x86_64";
-      sha512 = "565028e6aa408c734684518d7f3d033639ebf6ab3dbc74b682f291933f1141fbb7b758b0c1e8fed555067db0981e8a4f5d5c4e2e9c53d2ad066b8df269ff489f";
+      sha512 = "fa6e01c1085fa3285c5a5f0914d7ab689532aa8eaf323de2f9d9491cf4059e836f0fa528072226846503c4d68e335fc9340bfc6f252d547bd962288927fea7a8";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/kn/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/kn/firefox-58.0b4.tar.bz2";
       locale = "kn";
       arch = "linux-x86_64";
-      sha512 = "1f6dd3187c140ece200c16a4e80ff848131165603fcb38385842e8feeec5fd13db3d1ae415a8f428f2d22f20289a856bb3afc96d853cb9e31c5d1445a1a63dda";
+      sha512 = "1f0ce325bfc81dcdc7ffb0ad719f1330d26e340eef97fadab471ad1e3dd9f8109164f90b3acd1127d913f1a7821932c1777d20ee8d0aeeab9f833457a9103399";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/ko/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/ko/firefox-58.0b4.tar.bz2";
       locale = "ko";
       arch = "linux-x86_64";
-      sha512 = "103a51778565afbd6423a043340e9bad47156fad51776106aa0342fca022ca6481f7b13b8f2a51d2e9e8b1982f50f377ade1d73bf6b152dd61c329fd3456a1ba";
+      sha512 = "33e4118de281047e7285999db7331fcdbafaf9f38a995594274f3c37043c74a1eea947113afb0079cfabaaf4fdeda350756d8184b7e2da190ecac14c50e6a520";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/lij/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/lij/firefox-58.0b4.tar.bz2";
       locale = "lij";
       arch = "linux-x86_64";
-      sha512 = "4c92f4803f094bb5d64c58c6d8315e51e764fc80c1886e9c18a58f93a93f8794a00a4319ed90ba60ecc9ec4dbcc37f3e8960a8b67261673806a19c8bfac8d989";
+      sha512 = "74cd2c1b7d8f5123a46994d7525ca130741a742a0e26f28793514319eb1f68a7a336ecb672fbc9ce139765907ba97e4f54555a2948ed5bd3959d1f437ac51271";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/lt/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/lt/firefox-58.0b4.tar.bz2";
       locale = "lt";
       arch = "linux-x86_64";
-      sha512 = "83dcc50c0f7eb41ca6fb41a1b036b80a8ab4993334a632e60b9523eb8a4306db427beaf2527bc4bdd1143ebe6c0f4b406b1b9768ef8f3c03ce375e33cae6cc11";
+      sha512 = "c3bc7647cdf0626417de9c3201c5c70696c27bdd9eef79798891d9b5f9ad997b834eb2c7a1ab12e314ba1c80c1da5bae61d5c6d7accfeb92a2090c5c1b9fdd78";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/lv/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/lv/firefox-58.0b4.tar.bz2";
       locale = "lv";
       arch = "linux-x86_64";
-      sha512 = "27daf42869ae64f31d8d83f52e9d3f951e1277352276eb8436c2885e1a1de023b3985a0057687dca48ba69aed0ef03cf27770099e45a0fed5461de8cbaa0205c";
+      sha512 = "93517a601b1fbcebf9e28872f089b5e848d7a5ead4c03315615c44e266dfca475a080fbf54c113d5cb88e3587b0452e963e6cc63bf13bf7a0177bedd4db8020d";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/mai/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/mai/firefox-58.0b4.tar.bz2";
       locale = "mai";
       arch = "linux-x86_64";
-      sha512 = "9b7c38d7d23f6604963f280132b16c0a949530d7df88f47a5328d1ced1bfe4cf8f12fd6540b54a4608aa0efe09f35f870f18c49d4a8cf1a95e800b541f534b79";
+      sha512 = "4dd5fa8fea22fdbbca14b1b39f7bf4e2819068e818005ceb482dd1fa60e0c8239080818e79707ad5781e66f56b74a09d366b354112e9cbf7cd4c781ff46df08e";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/mk/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/mk/firefox-58.0b4.tar.bz2";
       locale = "mk";
       arch = "linux-x86_64";
-      sha512 = "1cb4b8304888fb9a4adadcf23b0c624c1ece8fb96a972f6d788f1b8936f05f8ab331df7bb949a4883673d193238a80919f728b985e0a9601f7c59c519fcf9501";
+      sha512 = "2f47ec9b476c5e26499398b0f9703693119f75210ec76ad650bddc945356384f968edccca88cf9b33eb781e1d0690fc9bd79816e344b28f797b186b622eab772";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/ml/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/ml/firefox-58.0b4.tar.bz2";
       locale = "ml";
       arch = "linux-x86_64";
-      sha512 = "e801dbb5f71922d09563149bb12461d4661eb877bb862f04fea418b9fd488dfb871deb97c131aa680d551de5d46e2801545d01f17fde06179290e12288e5f74f";
+      sha512 = "f11f2923782efc26add1279a5d60945c5a18fcfd204a2990760745225863c9bef4ae749163db683dba5fcefcc501bda0f39d1cac66a1e11d362f7bceca711dfc";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/mr/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/mr/firefox-58.0b4.tar.bz2";
       locale = "mr";
       arch = "linux-x86_64";
-      sha512 = "41eff5af28b452069fed8c8408dfe47b46ce192b6d0a996c6c5b0600e862424580c50251fbfbaaeed64d387367413f69ee2ed9819bebebf9fa67b2ff50e4417d";
+      sha512 = "90fc3e09aebe2b3d64853a78632fe12f2183c1477dc8349ccfbbe6a23e7ebbb3232c7886350455f27350811b33507ef54f3415b155753cec9d49583b65ea7e94";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/ms/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/ms/firefox-58.0b4.tar.bz2";
       locale = "ms";
       arch = "linux-x86_64";
-      sha512 = "544e03a7a03b26a5b2f9da0284325234149faa5bafda74895f6ea29743471e302cc33b5398bb5d3e0f2d14dc82b6e8a8d02927e2a2e2c2364b3e2d1f20bc3354";
+      sha512 = "dfeac7c5acb30bed00d9a1f39e67aac525b66424620095f830f5435045fc06c0605e474ca6b488d0e8f47fe50e6e68496fdce2dbe795808f5d381192f9cd8122";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/my/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/my/firefox-58.0b4.tar.bz2";
       locale = "my";
       arch = "linux-x86_64";
-      sha512 = "28dc75be5d3eccdff87eb738a909195b5832cd4deeab9f4f29915e372462e24c9160e0dad4ec9fc80cd14179bd1eb08e79ed96afed74ce053a43731b0a95ffbf";
+      sha512 = "d2e4aa7c8901a72bb4ba7cc988900622de3eec54dfef9ef6c4ec7aff8e46c3ea538f9ecc2698efd41ef48224ca3804c5a5a2e9b9804232752243f0298d579690";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/nb-NO/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/nb-NO/firefox-58.0b4.tar.bz2";
       locale = "nb-NO";
       arch = "linux-x86_64";
-      sha512 = "6c9dbe11b53af3ef09b9520df28c2ae606fc8ef552518b8bbe3816a871333a061f504b113e05086ecf590041182e3baa134bf6d84a45b6a5eb3c2fa43cbeaf8f";
+      sha512 = "4607f0b085224708a0f30d5ee232285af88e74f3ac0b5a3a667da40268dfe33ac22e130280915ff59e500c4031821046b60a7271656faec093cc509815183c71";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/ne-NP/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/ne-NP/firefox-58.0b4.tar.bz2";
       locale = "ne-NP";
       arch = "linux-x86_64";
-      sha512 = "80b819ade71f4ba3034d04d3f5178b1f4221ef5930d5f5429c5cf255ade70ccfeda42d87da3f4e227446576405362dcade34db285addf1bc2474404d98f96a94";
+      sha512 = "437f8dbc8c8e9bbe7879d2b97c9f5a0ea793fc5ef769aa35ee2ddac2b00c9e6f05da42f14de624f04b54c1ca84417df62cb572271d04992a126220446989f360";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/nl/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/nl/firefox-58.0b4.tar.bz2";
       locale = "nl";
       arch = "linux-x86_64";
-      sha512 = "a617fcf15d972552b2cb659fadf695ab5ef6953c7c81273ca7cfb5ef02d681c80d245ffa62c25a0ef6a894c9f1413245c50bff375c97e34b8a16ae30fcdf217d";
+      sha512 = "50d8f3eff2a1b9e335c76a4f2afbe77866b3b88bf5792f4a1754307da83514eaf8269b950edd119d452183f1628d365367e15e94deab43cb85da41c96675291c";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/nn-NO/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/nn-NO/firefox-58.0b4.tar.bz2";
       locale = "nn-NO";
       arch = "linux-x86_64";
-      sha512 = "e124e1b983dae9ce9b595423949767980289169b9b3609033c34176bd8d6fec9e7cb13504a8d03c0d42359aaf045fbe0ba66aadf0566acbc80840861676ae9ec";
+      sha512 = "9de7ad6506a48351a7cc593263fc3b2f87337dab69d01384fae68747a7da2eec47e75024327542002a36d837d12dabc5fd230b070ddee0d126e906b75478fbad";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/or/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/or/firefox-58.0b4.tar.bz2";
       locale = "or";
       arch = "linux-x86_64";
-      sha512 = "f7b8643f83ef6ccc0d6d3de8629808372625d7cd75d0bed8d8993d4fcfbf37764bb29ab1b2a2d3519cb6e5fe2d43af33e407a6295b1f770cef4672f20f1aa9ec";
+      sha512 = "521ce543e1f87362b7d2ccbeb80d469500f75a6304f4eaf7c3e8eca92ba99d007f0b5f535195ae5efc7648084df8bc44c6d0d8a4d98f39fe44f8f124c789f7c4";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/pa-IN/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/pa-IN/firefox-58.0b4.tar.bz2";
       locale = "pa-IN";
       arch = "linux-x86_64";
-      sha512 = "f3cfeb091d875fa35f2b76d5fd33c4766fc3d37dd4041b23e400e223d6be4e791a797cf95f534b935e6f40c28ba58b4394fed28c3beca7a097eb5616feb02924";
+      sha512 = "0ba02a3436d68ac15f10f4d24d1c13455c954495a0774e32343e51361051c987aae39e62f2c06b18c41fd162842349570f864e977196dace935c7d79255e4cf8";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/pl/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/pl/firefox-58.0b4.tar.bz2";
       locale = "pl";
       arch = "linux-x86_64";
-      sha512 = "a0f5e040ce4614d82f5ff7fb5b6e16920299290840a961b8e71c5fcf9c9aad88092d519739b21bbd330d03aefeb25cb0c8ddb9d75792297b970ec741043c6ff5";
+      sha512 = "e613cb59f545f654989c12c0ca9ded6a7d8a28123586a5a12c865d0db4ec9b74c0e68cb3304323f6d670f3fcbdcce92cadd1d97ac6d4f3507660f5c7e5dd3b4d";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/pt-BR/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/pt-BR/firefox-58.0b4.tar.bz2";
       locale = "pt-BR";
       arch = "linux-x86_64";
-      sha512 = "d9de5bd80a4658a4b7fbda8b22dcea6104a77034e62ac66ee4906c2f71f9048c9f8f3b85bce38a0a4c6f9d0243e23ad4ccd6db8ccadcd3a1d79a034554b5035c";
+      sha512 = "00b6c4c94395d29b395fb3c4392d1c42161c7f82b1fdf71ee10a7bd9d516fd6d5069a7a4ce0cee68a53a0975d5b6fd25892379f23c86f10bb27aaab62aa7055a";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/pt-PT/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/pt-PT/firefox-58.0b4.tar.bz2";
       locale = "pt-PT";
       arch = "linux-x86_64";
-      sha512 = "ee24357ea59c9936f8bd4f2ccab32d73012b9bdc0f6416350a30a0c3a726a817eff5a275f689dce78c0256816f644b56e68ce8642632ff2394bb89719873962d";
+      sha512 = "76d55ce868af0c3b902dc02225f2111f77694c8e985146799e1dd26bb5913f3d1e71d0e0ef940236bff52436bf41c00e04bfdc3f67a86964fcc14d1fa1193dae";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/rm/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/rm/firefox-58.0b4.tar.bz2";
       locale = "rm";
       arch = "linux-x86_64";
-      sha512 = "3fc05929e41b1da505831fd29ddc590b11c8cc68d656e6a29ceb36a8d4f1718d3e2c651bbe57dc6587d6cce08a71b2131e6310e3ea688f2950a5edf4dda5f14f";
+      sha512 = "3a88e3fb35d83a4555f39dee561441bfaac4eb8ea62bb57458c9cc26c929a2932940dfbf0feefa1d8486fbd76d9032e8e6632d31ebd83e7a3dac0aa9cc22a26e";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/ro/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/ro/firefox-58.0b4.tar.bz2";
       locale = "ro";
       arch = "linux-x86_64";
-      sha512 = "8d204165cb4a8b4861f2bdfdee197a621db698c767443ecfe25751345fb651be01d3d2d18de8cba10e684f203a6276ee71ed5b1b99a43d1df943a9b5147e2fd6";
+      sha512 = "1519fdc7eb0b5bca0e197f8cc9116f9664074d6d9a99f829fff46dabbd924c39b31735eb88f946b7f82397cf0c2adff9b2de98af957368fb6cf321a8ffd18983";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/ru/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/ru/firefox-58.0b4.tar.bz2";
       locale = "ru";
       arch = "linux-x86_64";
-      sha512 = "7b12852be30cba66d33b345fb8976d1edca871eac490d3c49f0ed89c48a772d48a4094dc1e52a32e103a3196f6bb12264b3fe46bf53a14ca0e5ed3eb49164d0c";
+      sha512 = "4fa9fb100c698c1e0b3cee171d178faf4411ec2a743432bbbefa78cc5bb03ffbf843064ae6f00f4c8a15e38283f446f4c4a92af5e2b48cc784aa34814725543b";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/si/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/si/firefox-58.0b4.tar.bz2";
       locale = "si";
       arch = "linux-x86_64";
-      sha512 = "7079174fdf891f983d0415cb802470899af11e792e3abdc00f8503116a007cec1177fc71f96f8b0b8d15576d2046690824d152cf7b5577f5cfbe0aece16c36d3";
+      sha512 = "0cbd382f800cfa049dcbe09b564bd816a5b601fa42f6b29007a9ea4f1ca5f07963f8844ec831e40459902bdff915e1b0aa23f191ae7447ac6f5a5aaaaf884d15";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/sk/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/sk/firefox-58.0b4.tar.bz2";
       locale = "sk";
       arch = "linux-x86_64";
-      sha512 = "820e8465d6b9bae28a572cf7ee3d2b8594fdb6fe54879151ab327f93a1313cb2019687ac335ecdb64c5047421832db50c05b01b0b52303a0cf71d4a320900557";
+      sha512 = "7a8f847bd3caba27b22ef7ef4257747c012847f380c8ec290ae911866e0510da63fc63776a863f47713063711f94e2c9a99db2f19dbca2513d11aba5003a67b7";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/sl/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/sl/firefox-58.0b4.tar.bz2";
       locale = "sl";
       arch = "linux-x86_64";
-      sha512 = "d1e55e5cb55c1894a39ec3eb11657c1ffb491f165af8e645f28d2af6e3ae481a04177345a76e91b769a68fcb2a84dc425363c153820be564ad015eaf27ba77d8";
+      sha512 = "cbfb964fc81a5ec1d7ecb2a9aee0b9a8631d923de49bf2d4da59c4e0ffcc7655a4080b50d38917977040351d812145a12f21b5b35e8918055acc994f5a7adb7f";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/son/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/son/firefox-58.0b4.tar.bz2";
       locale = "son";
       arch = "linux-x86_64";
-      sha512 = "1b46e24fab45edf3aa81535f282b73c8b7e5975b6f329f751a3f3300c7bb01fc77e08660eb01158473bc1c8ce2c1cb831da316d39ef4e89370b26d6fddd68fd3";
+      sha512 = "0773629654624950bcabe996f6862d9be15b7ee0392aabc1601e0ef701c083d3bfe5ac5fcb0a86ead67cb204566ba3566133b9661e8e5ca2b23b198df4ab3b82";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/sq/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/sq/firefox-58.0b4.tar.bz2";
       locale = "sq";
       arch = "linux-x86_64";
-      sha512 = "3e6ac70fb3f1c7dd7617caf254abd3f4c725019d56d6ccb15a8dffb6d5e5046ade6e6b50be8cf8239208a4c4458063c435de63ba7e9c6de4b93ebf3d3b7a8ca5";
+      sha512 = "996fee6d0c0237e009ba0218f43f80ce8198d3e912872b603ed140ac23f63b962e3be39205ae34105d92861c94a7e0613d7e482231312b6aa1ba98c2ff33131a";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/sr/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/sr/firefox-58.0b4.tar.bz2";
       locale = "sr";
       arch = "linux-x86_64";
-      sha512 = "fe2164cd54ec4ae280432e26310be2ff167a990a578ec1b6ddbdbdc14563c0e49f87dcd6358b745aaf6acb258b385dae97afb2a1fd6106e5dc269a0845740114";
+      sha512 = "e6fee576f58ec41bf6a6b5c59e6239d925d4d7d30adb2b9ebd0a0c2b11171c38756e8a700712bc1e47f443ab2a9f79e018feffb55d7c058f4c04616187e3c8d5";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/sv-SE/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/sv-SE/firefox-58.0b4.tar.bz2";
       locale = "sv-SE";
       arch = "linux-x86_64";
-      sha512 = "c79e3ff3c3a2cecde79e2e5b24bb9806df816a4a1fc3d0f0aae67471e4b107bbdcf6686414fad8e3626799f12f8d818023f0b71bb393b1770eff38d6169d70c9";
+      sha512 = "c0c680b6cdfcd32a2e14e10b9ef1c83cfb0f0aae23d2f71cb7b83beef00308553aba27fa512f4f9908b61b4ae9998701eec5b5414bfbdebc4d7d9f1c326664e1";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/ta/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/ta/firefox-58.0b4.tar.bz2";
       locale = "ta";
       arch = "linux-x86_64";
-      sha512 = "8266408b1f4e0fc2b96c0cde463619675f7038824c3ebb2c97186e79736431b77b35e0ae62fe09064fe631f07b77eb19becf6e435d4fbc096f41020bec291384";
+      sha512 = "384d41293d2e4f74518187cf377abbfc307c4b5215c0b9a5d9375bfe4f05638be53592ccbfe86699118d9609f63f0038b536f239f7a3435661708707a091005e";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/te/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/te/firefox-58.0b4.tar.bz2";
       locale = "te";
       arch = "linux-x86_64";
-      sha512 = "110dcbd4c13f9d917f78094914a25c8f7d80d44aee9553421130dc526c0d6c29bbead1e5fb2f778d955bf65436d983fea429de6f73b9328066541841f7475e02";
+      sha512 = "177df1b13c4f2a0840b69740b19d7aabecd88a5aba09ceb5aea8b8e71f179f9fd17a8226ec75c95ba4f4ec5014a1f08a347fdbd092004a27600a5ee8940d1832";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/th/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/th/firefox-58.0b4.tar.bz2";
       locale = "th";
       arch = "linux-x86_64";
-      sha512 = "1533d96c6f0e23f38c113515e7fff3caf99915035050cddab0ca021b176d7184b80e9bd5ac79d809a0d31b3be987f9e31367874b4c35adbcf62a2ce685d41338";
+      sha512 = "3cff95c2cb3f8859ebb076ae0ea9def0fa72145c00d525ac0100c52f7658e9e6435499071a0095d64cdbfe528fca3bb19401c770a6c117e80cb476a233a6b452";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/tr/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/tr/firefox-58.0b4.tar.bz2";
       locale = "tr";
       arch = "linux-x86_64";
-      sha512 = "da6ce35769007f140b9732d7d429def5267f733d8674a7a80b11aa89aaa7514743a61d1f22210bb7368416f570d7f0748609b31ac72ab80ffe0ef7fea3397bb3";
+      sha512 = "392fcb6fcc4442c53c6a15a4daa3c5baa731534849c7be9e487105e81fbe1456c65a486796080a0b22e694107ea4104557a68fb8deddeda3631b0912e71af092";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/uk/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/uk/firefox-58.0b4.tar.bz2";
       locale = "uk";
       arch = "linux-x86_64";
-      sha512 = "df03b9d2bc39c4d620d1886dc1d22eb70289fe8d6fd7ef429beb8170a95b5fb1fa15526b9b68bf774a3f09170d0573f642173a6302f8dc9acc41bd9f2604773b";
+      sha512 = "05175abc835802d9d864d29a99c2cf912c52d79aa4925defa07a95036ceaa68796206f95d49e95badda644e7f74a3325566c8ad7519ab46c605aa11d338c08df";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/ur/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/ur/firefox-58.0b4.tar.bz2";
       locale = "ur";
       arch = "linux-x86_64";
-      sha512 = "a0914042713f9fb91e52e35eafe4b6a666b670e951b4e6c3ed3945804a5640d06c5634eda943927a84ba274871242a4495b754280e4c601fd69c9e054f1b8175";
+      sha512 = "328d9636120ee0844e7f524c9b650ad53ea36aba5bc6ad49b129b946d38283c67b86ca85d3389333c2bdd9ecd9d1db9288d3c0c4527b72d9d3b80fbffcb72c4e";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/uz/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/uz/firefox-58.0b4.tar.bz2";
       locale = "uz";
       arch = "linux-x86_64";
-      sha512 = "22eb91f33b22b43a81cb0039aa2f11bccf6d83433897d0607d5a52c127366a3b75c18d1df2ab985090a724b278bc703e80370b8ac765bd891981620b0ae36a4c";
+      sha512 = "d950761bf7948a412e815c9800d4da6c1fdd262bc7f91c3d467b710b494be3bde96b2c3e4e5f6241c8e70a2d07e84ae45431b5c4639494c5dc1b4c1983fba643";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/vi/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/vi/firefox-58.0b4.tar.bz2";
       locale = "vi";
       arch = "linux-x86_64";
-      sha512 = "e6801f622d134be7811212ee8ed47bec259eea1463baeac098ec59e5687cd2ebe42d77d42fa0b18f4a054c7a392efcb6121ddba000323998901f46ace3a7fe4a";
+      sha512 = "bfbf7399d8123336b980878917cd87685a2890f16608b9a8b065bad8b8ad090d9e9997443f8ae9dc3bd86fcb36b2eec366be740a068bc38bf60b037688c775fd";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/xh/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/xh/firefox-58.0b4.tar.bz2";
       locale = "xh";
       arch = "linux-x86_64";
-      sha512 = "0c0ec3f3112ba5cb7a8df9c9c69714dfc585539b4a13632bba94c8e58b7e5a44a25ec4206c7d656fb31c883454a337e5c3cf24ba67d758fbe9841207c4b84249";
+      sha512 = "5ec8ca88c8a6816cb994ca2466c8f738bd65addfb38c9eb3323fd17f35a2d43a35d42db5f5fcbdab412656776a311c289c3a372e08eb508d38d38b45a109c2bf";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/zh-CN/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/zh-CN/firefox-58.0b4.tar.bz2";
       locale = "zh-CN";
       arch = "linux-x86_64";
-      sha512 = "789602749a56379b7edba5bf5ea9acd1d950782408f07f0ecf505575ef5cc94f580a601d26c4225c40d49eced4d844fe4213be2df52c83db7788b4a42fc10952";
+      sha512 = "98351244514a2d27759475c90ac7b2c32d501a41cb31fca82a8e615f3a278dcf784438a8b9cea0ab3b749643be5ddc6dafc826923a4f5f6ca13eb13c2a91faa8";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-x86_64/zh-TW/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-x86_64/zh-TW/firefox-58.0b4.tar.bz2";
       locale = "zh-TW";
       arch = "linux-x86_64";
-      sha512 = "44b7d87e066ffd2cb83c33dda0ea3edb18cb0439c3ffb45d78fc07109e370b6b8cb7e95379423162928e9f81d5be773377716af774f8b3378d9214049bc73917";
+      sha512 = "ccaf7939920eb7f9c1811a630385197e48d2589e509c82543431c04f1bcf4276dcaa85e1ba86d70168664d3663a975b1411e49290e50b753e311ceb9a04e6b54";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/ach/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/ach/firefox-58.0b4.tar.bz2";
       locale = "ach";
       arch = "linux-i686";
-      sha512 = "586c8cb8baaea42e694dd5f9886df52c4a34ec8224863127bd3b87bbe2594420b90a644c7b414b85db98714eaaecae88d8b91fe78351cf0e113dcef89d3e0087";
+      sha512 = "b12f478651fb431af807ea1a42fc2712ca374451bef103338dbac58f01627cf135cdf84f8b90eef594f6dd15481f629002cd4f6529e88cf62fae7404716ff2db";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/af/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/af/firefox-58.0b4.tar.bz2";
       locale = "af";
       arch = "linux-i686";
-      sha512 = "5d66112bd0b361b7a064efc184bf51d498a61a58ac97ff4a6d542b7c6be6f1802ec7da9cf89fc554f8d3e8ecea28d3d1c694cf47b628a15ddce6bb24589be525";
+      sha512 = "57dc593e92e547e313bb96b6379d233efe4e6b4193554049da9193a087482cf52a1598de497692dd34ec51ef9a38c679a16bffb30dac56ad367e8d159ca872c1";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/an/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/an/firefox-58.0b4.tar.bz2";
       locale = "an";
       arch = "linux-i686";
-      sha512 = "3726fa3ebc4d21b02a7165d12b0ef8fe2c3ab5b204fdcf6e8b71994ff48897631dfd220708da0365cb875de8b6e20ea0db416654d0de471989f8cc57f427e64a";
+      sha512 = "086e4f50346fefb153840c5d9bd5c75e780aeef152ce59cd8cc7c90979aa494ba08afe0a314a95d7167f4b51132b8ba17a21cc582afd40c81f48c10ed57e3816";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/ar/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/ar/firefox-58.0b4.tar.bz2";
       locale = "ar";
       arch = "linux-i686";
-      sha512 = "ba99e30e7cd10dad54df7331087a2667d8ee1397c1b184f7deee3ed15f7c6d6b111592e74be320808bf67846d1cb7278270a47cdaf9db1d0fd671387371a203c";
+      sha512 = "7e43643c5f535eec7a6e3e2e4e51b60f1db60b1654b71a387fd3cc0ca47581d2282775ad05f5e2d767cee6758dc67516ccacfacbdac3f6cf292fd3d2a8aead2e";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/as/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/as/firefox-58.0b4.tar.bz2";
       locale = "as";
       arch = "linux-i686";
-      sha512 = "db6035cc1b2a6c04ae79e4179dc5f1a64a910a0c8646e8cb93af63460b5d8bb5a07369b93dd4c703d09a39693a07c3bfb913e4ba6d45aaf3e125c407b38f6d6b";
+      sha512 = "a074b38f24785b20e89fb18b81fe7ab05f769adb7d31aa472ad8077bb04c88bb40dc95a0eb3e04e9aa1d01c82ec45bc7bc5b5365beef79a5309d73de0d9d915e";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/ast/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/ast/firefox-58.0b4.tar.bz2";
       locale = "ast";
       arch = "linux-i686";
-      sha512 = "42496b6755ef735527419453fab12497a8d6762d176faa8b0af7338c2e62cba2f2560ba0f7a22d6eaf10badeb2caeb6367773b19d2717c1bdad64149d74d0f98";
+      sha512 = "ac9ea79f307da943a559fb0096e4b2a7ed6290957bd8520b28fd271af0232b97c3a999b3cbe396fc8fdcb7c7a499e90ba1c44525c38d44088478749c7f3d67b6";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/az/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/az/firefox-58.0b4.tar.bz2";
       locale = "az";
       arch = "linux-i686";
-      sha512 = "c16fe3c909a0793cd91f320f94fe309e1f0b559cc84fb01ece5bfe455a1854701b259821f79fa6db8cdb6dd630a477e55e51793947661e0b3fb8aa26f3c4e22b";
+      sha512 = "5d6b07231aa47c52800ff9cf293766751eec725050f764b743210a257bb17aac954cd12ab4de422b1f0382365f8f6744c5c5e3808ee20c17cc52d69218cc1b54";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/be/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/be/firefox-58.0b4.tar.bz2";
       locale = "be";
       arch = "linux-i686";
-      sha512 = "5bc3b984ad38f105a922d1c614e1783d32a84956848f51797d4f1b3b5b9daafeff0730d103bb27313840b07ee97be73c30d6674a527f57ea7d95542742a06a00";
+      sha512 = "e9fee51c25027d60046d17b6377bcfa746e039c0cfa244b6d71d02e55da1078f938ef92de9ef9843a71b5e49ce5d5de867bc637229fdaf396a7a840eec4bc30b";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/bg/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/bg/firefox-58.0b4.tar.bz2";
       locale = "bg";
       arch = "linux-i686";
-      sha512 = "50f64269f264fe1c31970b43d6a0a8860a563154b8913b9a6d186398a6e6d80baf37bc0f091a6ff49115d44d01fca550cf1d65c16dc77d6498a236595be2779e";
+      sha512 = "28c43db31bd374cab8adf9b95b54720c0b28b080cbbc40e172d2bce607507dcb57c266196d892cb2ed43925d00dba79b556306dc5bb1796361775953126f21cd";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/bn-BD/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/bn-BD/firefox-58.0b4.tar.bz2";
       locale = "bn-BD";
       arch = "linux-i686";
-      sha512 = "be9cf4bfba0a65d491a586a1ea2ed6a2dd1946bfa715401763b3067c3388b02a86a1d53a7295ea6ed6b47cabdfa342d0f0ac6598e62f396baff74db5858f0c8f";
+      sha512 = "177c288a80d4d741cdde96020e8a65eb969af7a5e800a7a5dc3ada84d938e3a999958b3d4459a7687c0b70aacc666c6f31e005be5e0883ff58bce2fa9ec0b741";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/bn-IN/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/bn-IN/firefox-58.0b4.tar.bz2";
       locale = "bn-IN";
       arch = "linux-i686";
-      sha512 = "f448f52a639102c82396633f62741861cb2a3a0434a0e7185c8ed6e70b24153e606a5ed22ff003ea7ac2aaf6996135e7094e5d0226bbb8f143f0f3871daf5ad1";
+      sha512 = "37a18163ae0a0cb40ac30c35134e21d6c571e6e169b33c7b3cc68223c356f0fcc12ec10e4a1bd33f304cb49704d3f1b5974f97b8d2b2f534f97e2f280e89392c";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/br/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/br/firefox-58.0b4.tar.bz2";
       locale = "br";
       arch = "linux-i686";
-      sha512 = "f52471ee4b82c820813accebfd6563494d41ce7949449ecfbb86da45c0a4f36c0894b830ac33f96894b02e6785cb8389a965d638f75cdd04018730cbae41c7d2";
+      sha512 = "5fcc16b5964992eaf2628b369645a09ee3e4d14a3720923e0a39496796710a6ea276ada5a64fd007bf4a71a8aae2e3e1aa17992a0de8b552463bb6486c3a6be6";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/bs/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/bs/firefox-58.0b4.tar.bz2";
       locale = "bs";
       arch = "linux-i686";
-      sha512 = "9df7d37a1cd531c43cdba491ac5fb844c20f335058858cda88bd9934bea097d9d170e18b3b29ef0fbe5ca2808469b75a4eab767b37ed2e29ac7cf2141ade8f38";
+      sha512 = "c68b0e3dd4911e4a01831fb0b1b7c72fee7d0242ef275769a0e87729512f2cf2b997e0a1de37de683d324b8dbd306c5b3655f049c5d0c529306979be0a65149d";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/ca/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/ca/firefox-58.0b4.tar.bz2";
       locale = "ca";
       arch = "linux-i686";
-      sha512 = "43fb2e6b9945a4586070d433fe080cd2b9b8c0923c12ca084d6d21dc3e22164f470a3c791b5af181aedbe1d76e78cee3981c7fd1872f45815a8db267a9ccd74c";
+      sha512 = "7d68afc1472419f4a5503877898f2feb5cf785492a4d3d0f046069254a82aa342890595b0f2baea40a5df7bc4eb841b7709d4172690b67ecf3b858bbe7cbbff2";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/cak/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/cak/firefox-58.0b4.tar.bz2";
       locale = "cak";
       arch = "linux-i686";
-      sha512 = "7a76be4291a5d3f6bf150f09701df4390d7f74c0046694a220f4511468a815404713062ad560f75d35643548065a2340bc70c439e23ae14272fbc20375f5901d";
+      sha512 = "6667126181cd1f3f5dfe380808ddfeca047d8fba4c586dfda1e384856f943a68dc97dcf8e1b56ba3e84e0c554b47e5cdc6dfc62d928b198a3d6cf6e648371f39";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/cs/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/cs/firefox-58.0b4.tar.bz2";
       locale = "cs";
       arch = "linux-i686";
-      sha512 = "d0a8c61960d2289b5402f718db28a6ff355fcdbcda77124949c420c3023b57595559305dc763165550f0453ae0e4a01cbbd3fc37e6af9540c80f857c8b4da00a";
+      sha512 = "c3f10607714ad91a2e5035d5027ed34035279f402215f82cbf6c53475cf7d0db477609c2be7dcfcb175627e2d97a2f9e43f96beffa5ee832d377094ac2fa583a";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/cy/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/cy/firefox-58.0b4.tar.bz2";
       locale = "cy";
       arch = "linux-i686";
-      sha512 = "85d9dd9fbaa72ff350d464015f2ca2e810a66d2917f19a7830ef50548ea3b5de1a4e818fcdacaaf9e5c7009cef391bfd3818e196d89483abc43a1badadcfd41b";
+      sha512 = "52ff74ead4cd3d0358c79fb8b3b0ee75438bb0851b90a84f1a05231d4abcfb632b3cb2f4d543ff053a7ccf79140650429dd3378de96b3e6b5c75cf48bd06d157";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/da/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/da/firefox-58.0b4.tar.bz2";
       locale = "da";
       arch = "linux-i686";
-      sha512 = "f7a87024c27c0b7fcdaf5cee4c31235043c1c506003e04c71e60792dbc9a4cb3fdb972b335c3b6eb10fc9774b36dbb2f6b415ca90f4547c6979bf4568876075b";
+      sha512 = "b21bf4c84c8c7e651f9e382dca7377ff64a271c8e8ebd22d75f187475194e01dc3f9b21aeed5a620ddf48f9edfa876ea4de357d4a0414abc2b0574b359c2d829";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/de/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/de/firefox-58.0b4.tar.bz2";
       locale = "de";
       arch = "linux-i686";
-      sha512 = "b4f1fabe3de50583afcdc27a3599dfe9d2a08f2e8b1942aa0045df6059e9686d2f2f1fb3462c2e21d9e6fa1ef5a7849bffe2cbfe1d18bc70879a98ce8fad8718";
+      sha512 = "05c66fd925abe9922a9edbc5700c7bd0cc805942cdf950d35e8fdde29511c6af04cf597369d016506afeebbdc842abdb84708ffac6522689c1203f6014c06409";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/dsb/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/dsb/firefox-58.0b4.tar.bz2";
       locale = "dsb";
       arch = "linux-i686";
-      sha512 = "0d85cd11ad6c28c87d6df4dd9f5f16dfc37f885b1686ff85ea051bddd6f5b2db43db0a6b2f71998eed707533416b6af5e4dba209b43586a76e74c03ba26cecdf";
+      sha512 = "b97f482034f4e57e297c433ea41df5d1ac9fbf7112e92c54c1ca439df2e35033363d34a23d9deda1509f7057c573ac191f4fe86102dd5423724992e56d3e1e68";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/el/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/el/firefox-58.0b4.tar.bz2";
       locale = "el";
       arch = "linux-i686";
-      sha512 = "014ff2a89bd240bd32399732647b4c0cbb47ddb9e5a7705be56eee3df8c8b2c95339be61ed35893c4a4fe03afbff3e48c9e03d44f0cedd5c3694ead76d4ddd19";
+      sha512 = "ece95673cf8ac77e8d062934c7e01b09f60b0a4101e88c6cd777f402e95f2b6847038fd92ec76b79f0ff42c1da3657c594b94d6346afc6f8957ff63a2ea0ac66";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/en-GB/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/en-GB/firefox-58.0b4.tar.bz2";
       locale = "en-GB";
       arch = "linux-i686";
-      sha512 = "e8746eac5d253cb2e5968b0d2da6b596a3b14baa967622528d03db684f9b507cbcde59fc0ed6ceb64d4eaf5e1767abf1fd8e8b651bfbec1beb9b7a5019c8ae4a";
+      sha512 = "4c979a4b2c30079dc5262d5d4bd6fc55b9c368385849bb72e2bd197c9a6849d5c1db5e7f4e8a55dd9f38c383f90290a79d0cb53e3dd045380cd050a0408cbe63";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/en-US/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/en-US/firefox-58.0b4.tar.bz2";
       locale = "en-US";
       arch = "linux-i686";
-      sha512 = "ad0b071d92c3a882f81b7ac3e295e4234b9912bdca1ab70cae0d79f17b3f5fe04d30c70e91f5639b8c8e0f6759988f0f7bca3a0d4771ba3b60c63b08bbc71c8b";
+      sha512 = "5d6a83e863419e46474277cc09259f4417defa87dbf175756da16c867a2d683a3699d3a09ba0c6fa646b0f3ee87bf39bfa4d9723bfb9da8eda6f49dd7c56b531";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/en-ZA/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/en-ZA/firefox-58.0b4.tar.bz2";
       locale = "en-ZA";
       arch = "linux-i686";
-      sha512 = "4434b81ad8cba0b9c380a73feef18eeb1f1c043842b24a13dbe1059285dd0d4c6168f358a38a31a143e2b0f7c2d19bea08734d02a5f7deecd2a185226ae6d694";
+      sha512 = "da10cc0afb68c9d7f2ce09a84d9f09d9b5bcb2b73b573694eee739d345a0eafc9ca7dca8ab973f863cb277e9387de2a0329211d69cb8bc9ff71c3706934b0f23";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/eo/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/eo/firefox-58.0b4.tar.bz2";
       locale = "eo";
       arch = "linux-i686";
-      sha512 = "1f3ab8f6e3969cb9aafb4fc8ec1e8af9d2f883e4013851d822bce47153a1d06fd689e0e2230ebb0fb3eea81f140f4cf984a4b5286325a576bbf5668d5c247346";
+      sha512 = "464c19e1fda9acdeff3fe5d38ed19ca8ce6760a34f41833ed2a3e7d7465a0544f96fd15f09ec3e824e834be83792f011d4c2742d59225244064d6e54f2fc22f2";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/es-AR/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/es-AR/firefox-58.0b4.tar.bz2";
       locale = "es-AR";
       arch = "linux-i686";
-      sha512 = "b609c22e7cab67feb44be92f8ea3cdc86a512ee96c56c82273013a02c795bcd8da4ef40f586c94133118ef5ccc7968f21a27cbfef499bcd61be069e55c6f9567";
+      sha512 = "829b6992915287f1025fd7054796d5b9d98e4b8f3c45586ddc6af166c303d6d766b3b2d0bb787076f4bed76fd5be4a4e7d8fbd4981679afaa20bd03c50040f92";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/es-CL/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/es-CL/firefox-58.0b4.tar.bz2";
       locale = "es-CL";
       arch = "linux-i686";
-      sha512 = "b6bdd2abeff665239e8f246940ee65bfcb54f1831d34aee5264b3e7714ad6819a5dbe9e3107d169cbf8f2532bef1d68bc40d185c281977efd8a3f8d918b06388";
+      sha512 = "6ef0e9dcfbe5f6814583cacc16b38ca5e4248be824d69f19538eaa3143b6a811ecfc5185a1fa3e93673d8c1272c6e0f63f8d23aee7cb8037a18d58bb3613a1c6";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/es-ES/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/es-ES/firefox-58.0b4.tar.bz2";
       locale = "es-ES";
       arch = "linux-i686";
-      sha512 = "672afad688d5a03a1aba52d9ca29073dd2e7636ad049f98552978cc98285b5794b5ab854c78d169a14825455933413e5dea5d4779f5ef24447c1a414361fba37";
+      sha512 = "0212a70f544b83936fb50dcd8e9e26f99e61c4a8ee3c3e76cdd9dc8fad57d493c33f58145283eeda600d6092bc160adb30fc119ac434e7e8d6a84b57218592a1";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/es-MX/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/es-MX/firefox-58.0b4.tar.bz2";
       locale = "es-MX";
       arch = "linux-i686";
-      sha512 = "d10de0d07161e4cca3a7ca42fa7ec3941062db191f2d80325770f55ebc080be2c8ff9b3b8b52c47cd8422f6811696fd6dcad51cf1c2c4fd6c976bd197dd39251";
+      sha512 = "379bca3f19f0d801abcedbf5a38637e5bdd0f767270a3f8341e973eb3b5171c7564062dc04da2cebba5eb733db9282c7f155f4073626a5d204b818ce110d90f1";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/et/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/et/firefox-58.0b4.tar.bz2";
       locale = "et";
       arch = "linux-i686";
-      sha512 = "c3ea53b3422a9cf101eb737d2cb511270fa4b0370453dee86c74f6cf9f36f6d7a2c4f36b85b760ddd089bf655f540f8d12a1d59c259e8beb26b69ab345569785";
+      sha512 = "4ff8e6ebefc53f286b1ee9d65fdd216894d8bc08c86fd7ba0f3df8da1d44840839fe6cf8318ae1edd59c76d86c687fa0d4be7b09cdb64e8465b4afb1213e2a19";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/eu/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/eu/firefox-58.0b4.tar.bz2";
       locale = "eu";
       arch = "linux-i686";
-      sha512 = "1221a19d5fb265cc86fbe3a1f03d99d0d5a5088432d89624ce7c00f26dcaca5571f8b136be8fa65f4c829e6b5a371d22d49dc7bfd0c31f3c168a4abd7d49e8ba";
+      sha512 = "48e7b4fbb9a267f6ed04493d3794d5a66083e8dd95e2cc2ec444963bd3c45cc6e8bdec56edecd89855df658cadc581f3fdce37dccdf89125cfd9d061e0b475d4";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/fa/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/fa/firefox-58.0b4.tar.bz2";
       locale = "fa";
       arch = "linux-i686";
-      sha512 = "575757d295a420921db0528a8833cc69a7aafb13e4a51c63804b8c76517497f63e84aeb4972bdae0e7139233be50613c26179b6d7cd066beaec2d8ecdf429d95";
+      sha512 = "e15e99b03bc886b77ced27cde082ad4e4b40dd9012d43b7241b4e93dc27cfb9814e8b4711288b26dd0c6d9bd6512b2a34b16b2a5de3fcc410ffebc2a88bb119b";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/ff/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/ff/firefox-58.0b4.tar.bz2";
       locale = "ff";
       arch = "linux-i686";
-      sha512 = "a729c190bb3579ef4fca48c837c886f152bfcb550c29fe01a65f6f1186b7e80b71dde3a4f45ab80f282b04868cbc1291e1949a908b7075752fe0af7409c3fdfd";
+      sha512 = "14b994c2e8c3447c58b870126cacabd21cafe6c7875bc40982d4ba32ce2c6bd6bca3136d0943ccbc837951d9c0e8aeb7ae1dc3b17b754780960fbbdf4af6f60d";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/fi/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/fi/firefox-58.0b4.tar.bz2";
       locale = "fi";
       arch = "linux-i686";
-      sha512 = "ac7a6844df3a0183d9516e3f526d6e8729b831f241926add256eb790be4d05ab58c62726940eece24b0be6dde8530c62280c744b00117312e937bc024b16d197";
+      sha512 = "8e4befad6924531e976011cabad34fdcabce459249729486dfd9947121dcd75d3f48ed11b90e262eed94e04c5367bdfd7a7d69191b2e81dba7431995c561b21a";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/fr/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/fr/firefox-58.0b4.tar.bz2";
       locale = "fr";
       arch = "linux-i686";
-      sha512 = "f46400d33f72dc888ce686e270c981b0fb11b68207d89297288010df325a71b29f48200c34322a5d9ff493d9540aadcf5f30282fc1da0dff75cc63548534378e";
+      sha512 = "d9142bcabbcb71642cc845d4bc50defa71289813b2be2067ef2c2ba61d076c7b9a863c95974f5172a8e526b5c9b184f2856ec05cb642b4eeef00c76aeb800770";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/fy-NL/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/fy-NL/firefox-58.0b4.tar.bz2";
       locale = "fy-NL";
       arch = "linux-i686";
-      sha512 = "17e6da89a57a34e4609acbffdda18679fb446c3d931bf5277e10099f3ceaade22bd9db41e9d38da6db09d9150888544c6619a818a50737b429a6f03def94479b";
+      sha512 = "f67105103db7583b3a43d23c11b39358e87c1735407ab96c166f2fbfcfdab8e8da745e20d8b36e633920700fa7b84701f8b0b7f9e257315f54c779445718affc";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/ga-IE/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/ga-IE/firefox-58.0b4.tar.bz2";
       locale = "ga-IE";
       arch = "linux-i686";
-      sha512 = "5671564000d63a401e40db275a9ac2f131c9a0811b0165cf1f1d3769324eb481b2de95a29f4b3cb8935ba9808ece9bae4e7760c14764c8521cba1517bfa69626";
+      sha512 = "517c9f679437b7d0f04d57bc8f64d294d88fa12aef8f5dc86964d816253afa276d8501d4e456b50d7c4b11f543471461a6dfeae9a0bd14f79ca217530e345aa1";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/gd/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/gd/firefox-58.0b4.tar.bz2";
       locale = "gd";
       arch = "linux-i686";
-      sha512 = "f7c280869b2468c173f0c45a92301c16252365e5cd1fac0b3ec7a3e779325f0cb6a31bb89761e37b697dc5f1a5dcd8160d935769a683dc656f89ffc29995e782";
+      sha512 = "7e2511e74fa1d4678cf8cac6b8a40b21902e752616b8593780948b71403f674c45a692b1637a5c659187324322efa2d58a670fbc9f23c6a1c5f402e0c358f0e0";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/gl/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/gl/firefox-58.0b4.tar.bz2";
       locale = "gl";
       arch = "linux-i686";
-      sha512 = "75e161834e33a4d9e761f85b2cf1de2da88113503c1235d26a2db0a0ebd815ec12e6d5673aeffb368dc6f75877c52d67e59f27ee44e9eddea8f7efa17b4b040a";
+      sha512 = "0746fb9a1db23aac1b3661ff57b534dd420f422a5b0f7f396563308d55c1d502c37f7d6a9a97af1a20811f6c145301ca0e8e0e3a2c59318014ed0a404b815a4c";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/gn/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/gn/firefox-58.0b4.tar.bz2";
       locale = "gn";
       arch = "linux-i686";
-      sha512 = "5aeffab6468ba08c15d74cbbda355a8c51132d8f09f5d603e61c6caa04f1c57a3cd659463454d967a8fd68a17bda9185a0d281368381bed772d1b7e8c5722fad";
+      sha512 = "e27dabe5feaaceca81646175efade12fe9ca638092d9cdb900f088a1fd513404adc8368926291038adc9b4fdc08ac28788a99fdce65ac70cb9d6ebfd4913e3aa";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/gu-IN/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/gu-IN/firefox-58.0b4.tar.bz2";
       locale = "gu-IN";
       arch = "linux-i686";
-      sha512 = "89d204f7b931897a9a782eaf99b5cda7a049d35f7e4f3336b3f941d6234ae3984130c59a352052878a72602d6fd21e9725ec51fc2bf990ab395bfccc1ce202cb";
+      sha512 = "ab0e6b8e5d1c97feeeb238b39b9309da9cb7842009e5708952260ab30968ad7bef810dda887a8fe04ae844a3c4b018e76b79502bcf55620c85583156d18b038f";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/he/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/he/firefox-58.0b4.tar.bz2";
       locale = "he";
       arch = "linux-i686";
-      sha512 = "7e3bfa2d8fc1ab1640bd2310c596451afc25ebdbf5b0827e218afcc7144b126220bd4cc94c8c769c20b6f00c6ab338adf4602dc271a3480caa1db69b28e41409";
+      sha512 = "1a4c4bad9bcc8c8ec0adabd507037fd265205c75e4dc8b33bc20d00ab984f3e66b8840e5db3222f3a620f100d105e62f17b70fff163897bb15523e1b240afca4";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/hi-IN/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/hi-IN/firefox-58.0b4.tar.bz2";
       locale = "hi-IN";
       arch = "linux-i686";
-      sha512 = "803312f7e912059d05c88a1a6f448fdeede2aee53532fd67d685ad64c4961dd125c81ca9792a2ee781269221da738fdd7c76119a3b9d4ce6b9a5cf579af90388";
+      sha512 = "8acfe2ed250f101cf92135bc1495b820486bf566308a345f5bda764c8b1820a3005bf31a5618a98cd46e6a7901f851d0295d11d521424d541bec1d0a07e0c113";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/hr/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/hr/firefox-58.0b4.tar.bz2";
       locale = "hr";
       arch = "linux-i686";
-      sha512 = "bd4c68ee7fd5d7ae80907111f184825b94b1f12d02019cdf1511ec76ea98098b1935953b5c5759f28538f110a71cc7804b2161d29b8b3835a481f6f025b70448";
+      sha512 = "3575abf71b5bb8deed57c6d56d5d546c064e6d623c2ed456bb24ee90595f78143eab3de25b0b7e0fcd76e9a6c4be13d3e21d7022b2cc567b7158054006727e21";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/hsb/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/hsb/firefox-58.0b4.tar.bz2";
       locale = "hsb";
       arch = "linux-i686";
-      sha512 = "6d9d67e98cb39884b54e068b471d5e16e38897105ed890f14d322568a910fa29c5a3a927a31215133a8635e47800f8863afcfb7d88243b8cf9414b450c70f44e";
+      sha512 = "32e0b5dbd4c0cd81495fb896fb46e270152079bc0d3b0aeaa7de3902dac468ec2be28eb85fe4dc1f81fb8de0fd15576958bae124028c428461bd56b78969de97";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/hu/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/hu/firefox-58.0b4.tar.bz2";
       locale = "hu";
       arch = "linux-i686";
-      sha512 = "2f07c74f085e7490ba851448db019d7e0d5deef9a74e53c7e0e3bc13d4be5ba341032b9c63d5f2a7f631883858046d84eae5612166e966c330bd14777015a6ff";
+      sha512 = "830f736342df2fe9c5976cf6d6ad545ae86fa0f9b5b97e25046ff52648def522da0e10d396156ad6a770cb95075e92a9422d63bcdc3410f335fbd809c7bde6a2";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/hy-AM/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/hy-AM/firefox-58.0b4.tar.bz2";
       locale = "hy-AM";
       arch = "linux-i686";
-      sha512 = "91440eb5832be50208473b6474c0f13d794cc24a37b2f9a160b2f173fadba946b934fe0c0867b7e3bab605da6011f32fe834825f2ef229e0a20813f58097ef7f";
+      sha512 = "744c084d27b390363e59e7edc1e8e29ce4f6427ae4ef4459c95c53734c615e90e1814a88b3e40b243f487e3d2ffaf52315e4036f0d3eabff1c5630bd080e6b7d";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/id/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/id/firefox-58.0b4.tar.bz2";
       locale = "id";
       arch = "linux-i686";
-      sha512 = "b0a2504f562b902bf0ff11363c44bc6fece5c327d0acf9eb8f0b17d5750846df1ad1414c17387a39bae5f1ac33de9198b05c55b0f2a97590a29e6b9c243ff20b";
+      sha512 = "efe74ce61120c0194ebb1b1e0227b20e73235114902605ff07d6587027de0a198778f25cea0611c80ed0864dc2bcaefbeaf89cd49058f41cdce47a57d0728180";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/is/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/is/firefox-58.0b4.tar.bz2";
       locale = "is";
       arch = "linux-i686";
-      sha512 = "e3518d927758c3e6c0bf73026b3896ec44cd5bb0abc3e0a8e280e458c66b70a32b15d53a27b97671335fa3a00cc7a88032f11458962e48cb1e984aec6c22dea5";
+      sha512 = "629a26f738716229c9263405b1750b5fb493f55492035bee3983419651009fbf11c759b70845f5cd695b97df4140d362f6742fe0d23fb71af4cd8b3d8d021b0e";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/it/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/it/firefox-58.0b4.tar.bz2";
       locale = "it";
       arch = "linux-i686";
-      sha512 = "617dacd7122d8920c9b51974136b7834c079adf0486e9476f4e203805621864c47138a6bb79f05496f075071d37e45baf6279815e17a3640a805e80b7489b61a";
+      sha512 = "79e42cb21d29344e7e76a2d2a6202dfd24451cea34b5eeb0ab44ecc68085535805fea37a45393702553dc230a2ef110de5f01b0868baec91b26cb766d5430f81";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/ja/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/ja/firefox-58.0b4.tar.bz2";
       locale = "ja";
       arch = "linux-i686";
-      sha512 = "a0e21fe3a2eb933ebbf379294eebcf3c9f59f5331d4ad7959f5a1241aa4c0a90aa018c901d715274b12b2bde9533571ff164bdf71f081024dc0810e838f73fc0";
+      sha512 = "38a2eda511b6946fbe4ee17e13dddb7af4649047b1fa9f5bc16aa6012d22c7aaf30bcd5f79a1e131d1ff0ee3f9c53890a7bc023784326772d5c2a01cdc6bc846";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/ka/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/ka/firefox-58.0b4.tar.bz2";
       locale = "ka";
       arch = "linux-i686";
-      sha512 = "1f33af1629bd806aea449d429d7348362dcce82a5a02ed4930375e9701c700eebfe5773ef492fd303f68d86dd3ce47cd7c3f73e1a5bbf3d82bda1095e696cb55";
+      sha512 = "feacc5ed1903eb4271474dbb110c45386e1e5770b04da1c8ac0f191a316677d2e5bcb0a55df6d177531f8a013dc3e18c94e5bc76d37b7f9f7be9d7c45ea2ce3f";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/kab/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/kab/firefox-58.0b4.tar.bz2";
       locale = "kab";
       arch = "linux-i686";
-      sha512 = "84f8b464d56f70ece330d6cb5dcc9d7c65b201b4365bc030c02c4b9892ba8641e8686e0f0419da40d620397842c4dcf0de58e9cc6776108e99e9659fe0997a75";
+      sha512 = "e05f335ef89b082e752eb02b8bec76d2543ebdcebb2bb41f9e7dc50a02e0721745724c30f5fee41d292367387cc6487059dd6e3f31c1f0bbea2e0bb177ad65c3";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/kk/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/kk/firefox-58.0b4.tar.bz2";
       locale = "kk";
       arch = "linux-i686";
-      sha512 = "83774a6b52db454e9a8b18b1ca7199f52ff215e5e35fe7cf0d86de6ae61af3846eb25510fdc7dbe670fc227688ee97b1ac6f25fb6860575431500a0b02eeb4ae";
+      sha512 = "343c281cabbcd7379d1dbd6320fd64c72ef457dd59665b1246bffcd07ddf87579a0fb5eb192bc9af1b429eac8e5fbb74d543c413cf03026d6bfe5f9fd47e31d5";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/km/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/km/firefox-58.0b4.tar.bz2";
       locale = "km";
       arch = "linux-i686";
-      sha512 = "6d64e1ad6f6ae88c4d32b6ce96c7f72c03cdb1d13fd25c819e8aabfed07b16bc1ea308f991c8671b6812ae2f91114ca14ef8049bf0a95dfa4b79d11a38bc8afa";
+      sha512 = "b96edb7e97a9afdc53e288662c6623acf0a657b299d0f6190ff1a889e35be3612722dc0b4b1223fe327eb5b40cf6aa10c6cb1c503e2ae1bbe09cd71117cd0890";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/kn/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/kn/firefox-58.0b4.tar.bz2";
       locale = "kn";
       arch = "linux-i686";
-      sha512 = "46bc7f686d971754d1ca3040fafa5573c1b4c6df63d91511beed6848b15717e4820b1a1ef842ef5704dac42e51cd6102102f0566807a2b1ed86f8fc5d8e1cf2e";
+      sha512 = "adf2d2c731fef707dc896e4b90989781f7d3d0b68c71b5eee5c2681606abc57adc2384d63acc4428ba3ae97f9adafee31aa9c28896fc28e45ee8b864cd3646f7";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/ko/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/ko/firefox-58.0b4.tar.bz2";
       locale = "ko";
       arch = "linux-i686";
-      sha512 = "1eecec7d2ba6c2052f26177082384a48505ea2b88fbc5a3880166b11ca061ce77f9e08055776b9904d1d677ce072a87bd9f703dda51667f3fb50b62b42d6bc03";
+      sha512 = "72244f570ad4a8cc486c5bc1beae4ad82242a282dd19017a0813be7a06c0ed6adb1b7aa84881443b062cfa7f2065fec5117e840dae235e5d6aa30789d1c5b8a5";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/lij/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/lij/firefox-58.0b4.tar.bz2";
       locale = "lij";
       arch = "linux-i686";
-      sha512 = "20a4f1a52da9e853a40049d7fbed2435ddd48f748a453ae94c9ea14bfae3082aebf032c8f573104eb07317db4ebb970992db667010d0d8e0af6eef995c6481ad";
+      sha512 = "6e61392f2c311bb1b1fa575f82ebd0d114a4834d4b0426e956b74206887346f2c5169e2fe23361374007490d0653168636eff015c39047ee7db914ef3481c051";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/lt/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/lt/firefox-58.0b4.tar.bz2";
       locale = "lt";
       arch = "linux-i686";
-      sha512 = "b427ef0a9af8c10b52d4ad55da69d314a55da4de8c68572c57a0983f3e8d566f1604f28c06267736e1d3921cf81912a8829bceddd0cf72b60c08cbb49a190c6f";
+      sha512 = "333837b7277c0bc44357ae3ff719827668208687f183d10b5c44dead23962633ae2928e0792b84c5282112926f844ccc615f7af49380e731e6e39b2eea3603ef";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/lv/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/lv/firefox-58.0b4.tar.bz2";
       locale = "lv";
       arch = "linux-i686";
-      sha512 = "ff70e130c43b3a5e6b378aa4c048e5b92488a75b8c22a4df4a08ff1a100d63f02dd1bcfa5d4713dec79f65bbac31d3078f786143497c6b0a3d49b545ff43613a";
+      sha512 = "a22016dc2177958c7e28be1949e27ae9108d99661a15af2c1b89f38e7299a15179f0038130d07359de9ebaac9651fac8090558bafb87d8830f84420f74cde64f";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/mai/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/mai/firefox-58.0b4.tar.bz2";
       locale = "mai";
       arch = "linux-i686";
-      sha512 = "cfb436e43c1eaa7c5d7b0e4102b79a4e68833591a3c3b09df084533c0ac445bc6ad9a7f4e6f3e3fd0c4ef10c5c177ed7149c992742aa3512c0761a15a64e808c";
+      sha512 = "036289b4410628a418c3f1aa7ccf556bb80385ce5dfe87a2687137d7a2c81abc09cd1ca396cb3b7cf44e458a647b03e97e148fbbc9b79e6d89c882e24f6e692a";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/mk/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/mk/firefox-58.0b4.tar.bz2";
       locale = "mk";
       arch = "linux-i686";
-      sha512 = "59c02906c3ae7f810d53b04d8eb1ff6255d62dc3062d5938453a37d50bd35565215e6df9cd13eedd552d9121c415ea94f6a7b507c50b510433c41b6451f1f61d";
+      sha512 = "2a6665a6e25a1e5f6f43a2494d57bfb9a25738ba163aa9023b98f4274829d3610176280e788745428ccf15ac5e92744caf2ea01a1ae2db8e51372d7edc8f5a86";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/ml/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/ml/firefox-58.0b4.tar.bz2";
       locale = "ml";
       arch = "linux-i686";
-      sha512 = "84c005fa8b3310ee98ec57e882205a465349481bf4cdd3d2daaecc7104ed82882d93df133f6945a2bab2e0b03ef444435438670674d426f7902ef55ead3ad4d8";
+      sha512 = "c07e97170ca095f05d3f08e3c739bf081ac2ff9725e6ec4e3e226675433a81937e588bcb7e63a64d2fedf1609ccbaa897c2e8287604d9934af179f893cfd0626";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/mr/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/mr/firefox-58.0b4.tar.bz2";
       locale = "mr";
       arch = "linux-i686";
-      sha512 = "0bd928955589fe29d3801cd4995d9b20c816262549f96e894d06aea026dfcb621aea12abd161af991ee533491408660e38dd8c95af2cb91f24ae1cd6de949c07";
+      sha512 = "92e68c3b4a22e0e79f36f75c8ffb21a1d3d19fdd738534b9459e6cfbd38993a1fe8b3f3af27bf56a54dca4bb64a50e498e64b67fc7ca4ddcde34ee4177ab6cf6";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/ms/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/ms/firefox-58.0b4.tar.bz2";
       locale = "ms";
       arch = "linux-i686";
-      sha512 = "b9486a558d50b1afd2f7b2dce4a932f233635c2c15c08ca39ca80e83b1319ee1db59aeba679cedee109e4bebe8082017aa7c61ab79bb39238e3c231435a24399";
+      sha512 = "0f3f95ce36a519833e742075ce0e13e31eb84ae9e6962ea110a8e947073007f298b2c98780f6ecbae7446159d88024d129120a03323fe24e4024fc1e17dccbd1";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/my/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/my/firefox-58.0b4.tar.bz2";
       locale = "my";
       arch = "linux-i686";
-      sha512 = "d3caac45f5923c01c5c2f7515f2d813351fc8941b8ab11e856b69353f7147bc8c8b06c535642b8c04945c50f923533ac06f87fe3b3a5a818024cd42c08b71a03";
+      sha512 = "f61e094136ec86b2fa495c5d5abb633b4463087ee13ae3ecbfb2d8657def809fc3a7b80df49caa9fb4a6d2403923d6050d77b942df9a157749a96a4ed54d3764";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/nb-NO/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/nb-NO/firefox-58.0b4.tar.bz2";
       locale = "nb-NO";
       arch = "linux-i686";
-      sha512 = "56dd91a54b47451bebbd2fdddd5550ee2f8d4339bf46a38d16598e68d54bb853bcc03bd5db946fb800d501c1aa4630f8ed35cd0d8789ce260c78dac0823d7308";
+      sha512 = "1e6e85162766a03c5fec821451fbc52043e5b15356f9afde450d9702bbe29a9a602aaa04d1dcd257ef242c61871f4b1091100a4fcfe15a06f4c544b62bcf3bcf";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/ne-NP/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/ne-NP/firefox-58.0b4.tar.bz2";
       locale = "ne-NP";
       arch = "linux-i686";
-      sha512 = "93667ea20de391de78cb8d2a0e06c9015998d00fd4a9fd112912ba93855cae49ce0456fb562bba8b2a32875d4e891ed5e5253517d05ef2b8e6a48bb884f55dc2";
+      sha512 = "85cdb24f8178572914e63729036cbf7ec2e8adab6dc90475e3987fd57154163c64717fddee8b268497383c3de4b992636624c4d23f13ab89a2952a028fb9bfce";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/nl/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/nl/firefox-58.0b4.tar.bz2";
       locale = "nl";
       arch = "linux-i686";
-      sha512 = "9255942bc49f5fd871b4d1c701175a4b74cf555ebba1b89bc8d5d78b9d1db9fc5409c162c2434b78f3094062eb204765a55f235695e6a8c2dfefd70c14cf9fc9";
+      sha512 = "58390ac0ebd74152a7d14e7aecefe0008f0fc6d67b6699a713db77553c0d719e0b8839ede29908b228d6702b1fd7e0ad3e1419caf3c0953f684815be88aedca0";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/nn-NO/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/nn-NO/firefox-58.0b4.tar.bz2";
       locale = "nn-NO";
       arch = "linux-i686";
-      sha512 = "1a72ee04194b5fd4c0799363eb55bba6f993ec51fd920f5a7fe68c06622aa8d92ab7e014275b66fe4406c1f44276d01b34c843c84d16e523632fe2697661a228";
+      sha512 = "5f087233038a2da9429295badace4e0cba28a949e4e2c2fe179dc14e98d6c4c39828407481a5eeea3dd4acf00921c7ba957c6b400fbdb9b4b57484177c8c88a7";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/or/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/or/firefox-58.0b4.tar.bz2";
       locale = "or";
       arch = "linux-i686";
-      sha512 = "8b0230279f6d2563e43a0fce11b86c302d852c8acf72a1d27e77d6480d63252518ff5b83ee94b7e5188f687f75bf8929118d01e42e4a7335c0fb5c721bc991af";
+      sha512 = "3bff1c1cc0c08b6f893052246e0e149507110fb19b2deacb55ad84a2a0fe75eca21e9c835b54ebea913e867e6603a1eba022d261de8c7d881e6ec4fecdcea45b";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/pa-IN/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/pa-IN/firefox-58.0b4.tar.bz2";
       locale = "pa-IN";
       arch = "linux-i686";
-      sha512 = "d7feaf16ea00a77ab91a9b1017f3589e6ddca518cfdf09634fd74142d0a4ce0a87c06ce373a7dd356236aaed6673b3d274bb59fad6113a10cb285abc663ef6a2";
+      sha512 = "5a9bc16e5ab2b3b103d17f360154e3fd17a73dc7ee7dfe5ffacbea25a1bccb0f733b1620a06453ab3d5c7ccedef42ca70328c3e540e668720c0083ebf546761d";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/pl/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/pl/firefox-58.0b4.tar.bz2";
       locale = "pl";
       arch = "linux-i686";
-      sha512 = "4da447f1beb6eefab3af199090382a1305332802a9e466532a3237271540dc8d1d7b32795196c17a7b41e9884276beef294159db35ca52e3a289e171844838d5";
+      sha512 = "3733184ab62c6399f27ebaf284c7b8e59d7f5011e12f6fbbac44f115a58aacee6d47c39f12d12b6278655fee8aa205446d7c3c6f0bb20a1520e08f627088ea9b";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/pt-BR/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/pt-BR/firefox-58.0b4.tar.bz2";
       locale = "pt-BR";
       arch = "linux-i686";
-      sha512 = "77bd9d6d893f9c89bbfd6feed241155ce1b6b2d6c3e31985e64fbecac7b254dcae3c4ec7418752d2dc0a9dd820b4358e77011087a61414f320bbf18e93d0ec74";
+      sha512 = "8954470d0b496ac56a66efb37d65f373f58d0bb813b7a251d6ebf1791e366c97d449454a8fec845921a43d4dedd28ea74d2fc6698b02f1f86de2778001c29c5a";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/pt-PT/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/pt-PT/firefox-58.0b4.tar.bz2";
       locale = "pt-PT";
       arch = "linux-i686";
-      sha512 = "29c6bb56aa2652aec25bc46f46aef5743ea6023106a109e50878528755e31ddcb6e641841729415453161c6c3ffea1a2888fddc046077a76aa723b393ae1c90f";
+      sha512 = "a9332e31afdac981d363437703a89c142490d502402a88c12988fdc27679982a55e9e9777d8f1100720cca1351233d066534efff4eafd23096d804592b21d3eb";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/rm/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/rm/firefox-58.0b4.tar.bz2";
       locale = "rm";
       arch = "linux-i686";
-      sha512 = "0d28de9c90068bcf336959588e2f202fedc2e5ff47d08fc15b4baf127ea79162d89080ad933cc7e57c03270a5d86100073a403229ccefe590369df4b085eeda2";
+      sha512 = "19efbc9f11c4c08053b34324fe7bcbf4284216f2805896654d7bea2ce423f25c12663ae3ef5e046d8b9f9bc8635ed0b9d84773605503166523d71398c506aa51";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/ro/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/ro/firefox-58.0b4.tar.bz2";
       locale = "ro";
       arch = "linux-i686";
-      sha512 = "a31114b63d5570327302cad0c1e77d7e6ade42a65f53dda70434e3043d1d5188d96791572433d9fb2acbaa1ff5110c9c24cd022c1696867ff6c2999571568076";
+      sha512 = "f504835f74fd2df2c399453d4443e3bbf01e3c446b09b66e69a65e811b39700325ac1bf7f1184df0633808745c8c9596c40ffbe8458ecab8bf235e2043961e6a";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/ru/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/ru/firefox-58.0b4.tar.bz2";
       locale = "ru";
       arch = "linux-i686";
-      sha512 = "ee8aaa73834322c22b239297738eb2ced76a1c2eb7431288ebfcf100966599eacac11ba7e00fa9211fad6c8e624a0f0988552ff1674ac0395ce96c755228cc1a";
+      sha512 = "b0825ea134e1598d3e48509c665be509ca5fa072dfd42e7124cbae2840103beef7cb9edb7bb330d6c68737849142305c8c78405499c501ae6ba32fb7b1f8af7d";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/si/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/si/firefox-58.0b4.tar.bz2";
       locale = "si";
       arch = "linux-i686";
-      sha512 = "22bdfb93f5f153d5ec5556fb8c0e04183c892bffd616eac296d2f2b0bd8ff32bc04bd204e1e62a56a52c1fa00c9d8a309bccbc353179cf3ef1b8d74a4e0c7168";
+      sha512 = "255cd1e0b4c3cd8677e84da484b3db6ee2cf20b47cde8d8a0daf581533451342ab6446d1b0878abab7666e8aecb9138896f00efd36f7cdaf57ae2a705d9ae448";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/sk/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/sk/firefox-58.0b4.tar.bz2";
       locale = "sk";
       arch = "linux-i686";
-      sha512 = "3a3cf394d15b11dd95fc0e597fd327d391f06d7a0731b3b57f7a9bea1a05c39b6b65b8a1092f44edd16f08ad2ca8cbd63730650531d1697fdd3fc55a1dcb6c01";
+      sha512 = "17f8b8d36162d59349a3b104c869ff463c9a2a243cc8cd07a55a0506155d98ffbdddc9eb44e17529145d857a583e2cde537cb69cfde3d79c00419837d1ea25aa";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/sl/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/sl/firefox-58.0b4.tar.bz2";
       locale = "sl";
       arch = "linux-i686";
-      sha512 = "cc27b4356c292b41756eba6debad5b4b18e24435d90c4d2b8afa622328ab96fcc0c854cca03d6ff6fd648d3322bf01a57f9a83fdf5966a7467575dfb1c227db9";
+      sha512 = "8891feaf837113b74248dce15efcf62a6ed6e3578d9fe2f2cd305dc1123296677722c79b40a3f303edf45b976efaaf37b8dd40fdcc6db0b7f99ca209a0bcd626";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/son/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/son/firefox-58.0b4.tar.bz2";
       locale = "son";
       arch = "linux-i686";
-      sha512 = "7dd44cfdd59e0e1bb71aa3b2ae8243751bafad89e6639d13d0efe4a3ab99ef34d87ac27f249d768c457e6ddd01d574beaa8ba689a7b85e9c1ce841f2506c55f2";
+      sha512 = "ec935d3742394b6637ee81a33e93c927a978d2b220db60c628d62177213453fa577154c4237ef0f72fed0ccd53626e2fc4afdf7be94fa66b590f442a0e1a602f";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/sq/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/sq/firefox-58.0b4.tar.bz2";
       locale = "sq";
       arch = "linux-i686";
-      sha512 = "60d7b94a02b6eed876aa7d8cdad849bf384d0f62efaa0590d19907d18d9f42cab2b77b0ac93ba2eaa721d44237e1256fe092429f7c95de4c38c97e8e3d7cd2e3";
+      sha512 = "861c770ed219d0734cfe3b9101e7acea39ca61d17cbe252ff3c8cf959841c03ead307761797a741d9c94e2f6d4971ff3f99bc56c8f48340b9fc8d5fae363255d";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/sr/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/sr/firefox-58.0b4.tar.bz2";
       locale = "sr";
       arch = "linux-i686";
-      sha512 = "268fe1e88100cd55fe5ca1b3c2a028e436de0360e0c9e95ae2f77176e67f975f1609e97447eb98eefe82d188a804ffb04c05eae69ef9f6e405296f99794e5f33";
+      sha512 = "b775d9b1e6b2502338afc88a0a6e250460a8f0fdd22c9001b45f3f20b33597a0a320bbdb0d784453aaa8a1d9909e9e5bd8cd1c74f197052a18deee8445a2142a";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/sv-SE/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/sv-SE/firefox-58.0b4.tar.bz2";
       locale = "sv-SE";
       arch = "linux-i686";
-      sha512 = "39c049e89a7e48f9f1d965d8fe43499856c3cd1ff5d86005d90d486b1cd04adddc5ef5246c71908ea38aae995456aae22124386b5a45d53e86e3e74380193bd8";
+      sha512 = "137e335a006602180aaa17a3e055d6beb28563294c7315d7d35f09c82763857bef97005ce70b377b4abb1539eaa9632a4573353649ce72c41f4596e93eee4b10";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/ta/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/ta/firefox-58.0b4.tar.bz2";
       locale = "ta";
       arch = "linux-i686";
-      sha512 = "bc4fc2ea66fb0701d77ebc31c92d0a72775af52ed8ea7273a470783f972576349db571c861835d78fd201cb28d80fe4ccc5fc566af61502e74cc8e72cc1ac3a5";
+      sha512 = "3ac530e1074b6f92f3450a4d0877c7c90b6fa27393740e32ae71af52bdbeaf8757fe6d1832ec5f7cb16fe4e5f0ddff66cd5f6f34891c1988c92126958ff67848";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/te/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/te/firefox-58.0b4.tar.bz2";
       locale = "te";
       arch = "linux-i686";
-      sha512 = "73090fb7df13733d6dee28cb6b9bf40aedf19ffa85149a5d0afb24732b9420f13b8d9860494f83a908c54db9d6e864eb73ca80cac549333f6e3a24b87c8f7337";
+      sha512 = "28cecd40afa234af8288baa5ef86b7c3110815b89a6f5802635343a9db51f5c54ede0ba885abe125c33cbbed3bdc6d7090b27747bae0f5b6b020a5db26dd77b0";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/th/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/th/firefox-58.0b4.tar.bz2";
       locale = "th";
       arch = "linux-i686";
-      sha512 = "d6f9e42773736a179ed85ab2767f74270d868adb749286c1221484296f269c5087074e40678bf3abd5b420de3487d934982e53f7d094b98b1faf84ae9b19b7ed";
+      sha512 = "05855973d1d00526301a41c506092af083642c965f09eee93a056ca513fe83ed4185ef3bbce77da724e53e8f92fd6815ff0add01a84baa26e8798c71d89fdef5";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/tr/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/tr/firefox-58.0b4.tar.bz2";
       locale = "tr";
       arch = "linux-i686";
-      sha512 = "f9714e0d2340ed9c76a67c733936485810cdf2e3b38c32e1958fabdefcca989102c175c77a34eab30fce1270076a81127ae14b68b8371aa86bc2be2051db4a0c";
+      sha512 = "6a80ffe81fdbf2e1cab35bf5d6b4ea9fa8a88bf84a912453f35b54558edc66c65e27e67b9be1163bcbcfa2af19a3fcefd8be7d145f198a9ba3368020de943a1a";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/uk/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/uk/firefox-58.0b4.tar.bz2";
       locale = "uk";
       arch = "linux-i686";
-      sha512 = "784692df6d887e23480cc66730a2e487440d22812398415e412e2d8bdd1f1f9f0235a85be0f1dc55037d3c964996f57a1739f1ae54fc8857d211715a20a40c5d";
+      sha512 = "2bf3d229dc4ce5ca426084bbdaa7057d9ed0257a69d3c15a14d997e52afcace73242edc656c6be257711c69dfbb626fd698d5c0047162bb4f283512065bb5982";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/ur/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/ur/firefox-58.0b4.tar.bz2";
       locale = "ur";
       arch = "linux-i686";
-      sha512 = "103d50b878d74827f11c79005f008fb8291cfb8c062e136e2d965bc61200fb6c82998ef3bd9c186a7ce5ae1371e5f21ee6cc6d664fbd60f737b7d05a85abad2f";
+      sha512 = "b3f05d0da3530a4fdffbf94b3f36587a269b784826813c5d8c673715afd20392355b37ab91a5ea952f51dd5fd0db179dd2b0070a87f88047cbdb2b8f886cf201";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/uz/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/uz/firefox-58.0b4.tar.bz2";
       locale = "uz";
       arch = "linux-i686";
-      sha512 = "869230cc3f649a9ab78a2de7dd68cd6c0d416de0f27640c1b2bdd80c88acf71b653bb9ad51a8cc7a8c2be9bcd7cbf5ebe5574577ad00cdec542a85e19902ecfa";
+      sha512 = "cf43700c73caae4d493b740e8698e75f456c44f8a994d97bb1db4bd204f7bd69b6d872792c36f495430d48be0050744983e2fc588b53ac16279e82c7645b505f";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/vi/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/vi/firefox-58.0b4.tar.bz2";
       locale = "vi";
       arch = "linux-i686";
-      sha512 = "f80a57dc3d505701ba4a79819988133a74913918ba96692ed6e6d4479672e28b5c4acb06b978be3e7494ff868737992b8a34223964b737a7346fecf2a93eec5d";
+      sha512 = "efdfbb1a9a2a723d78a41e32eb14ce348ac8343eb6c0a063e0f95270367e31cab6c0e78e4bee7ebc6ef9d54345fba2891c3577ef614aa83875d9e99b872e6b87";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/xh/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/xh/firefox-58.0b4.tar.bz2";
       locale = "xh";
       arch = "linux-i686";
-      sha512 = "662b14f48738d32b88c14bab1730e73ab208e85317a4abe8215419642299020a491d22299196091b40af41e88fa4fdd6794385152d9eea49f2aa9d6cf800c8bf";
+      sha512 = "8733b3084e2a81a4c27ae5475ce308ee5fef22231bae466f6c75541aa91c5de1906698f81d726708fb85b9456c87824e9037ffaf45bbbf4eacc9c951edd3b75e";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/zh-CN/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/zh-CN/firefox-58.0b4.tar.bz2";
       locale = "zh-CN";
       arch = "linux-i686";
-      sha512 = "42562df31b9f69b0370c01f281f289bb7bde34f5c82e43d46cf22084dfd12ecfea7a340116ac16744d5f6af04bbb9eb48d31b610dde34def50860327b9caa9fa";
+      sha512 = "633b6df93240ab1abeaea220410c312c4a56c775b5be7488e78911366b49d155d52018e4486bb67f55ebfc66487590ff6b3eed0b12401a4d777c16775e39cc36";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b2/linux-i686/zh-TW/firefox-58.0b2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/58.0b4/linux-i686/zh-TW/firefox-58.0b4.tar.bz2";
       locale = "zh-TW";
       arch = "linux-i686";
-      sha512 = "71965696cd645d00cc0c2f212e89bc63e023f6c36c3182ed0169839550752559d8c1a04ad47c832e5113c321a54209e00ff598dae7cf5a46edb169176f3cd86d";
+      sha512 = "a52bef9af6b707cbeb90c2d18e8355e8a8c50f464f5288f046e57f0eac9ef3b6f02c124902dfbda1b6d56eec819c867f93f5657c6ba30eb7e5f59e6479ef683b";
     }
     ];
 }
