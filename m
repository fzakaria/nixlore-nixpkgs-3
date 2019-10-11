From: "taku0" <mxxouy6x3m_github@tatapa.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] thunderbird-bin: 68.1.1 -> 68.1.2
Date: Fri, 11 Oct 2019 13:43:57 +0000
Message-ID: <70977.patch.72c53120b2f0@nixpkgs.nixlore.dev>
In-Reply-To: <70977@nixpkgs.nixlore.dev>
References: <70977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70977/commits/72c53120b2f0f1fe50b2704a15447549940dc582
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../thunderbird-bin/release_sources.nix       | 490 +++++++++---------
 1 file changed, 245 insertions(+), 245 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/thunderbird-bin/release_sources.nix b/pkgs/applications/networking/mailreaders/thunderbird-bin/release_sources.nix
index 6dfb6780f0db..3b7b9771eaed 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird-bin/release_sources.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird-bin/release_sources.nix
@@ -1,615 +1,615 @@
 {
-  version = "68.1.1";
+  version = "68.1.2";
   sources = [
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/ar/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/ar/thunderbird-68.1.2.tar.bz2";
       locale = "ar";
       arch = "linux-x86_64";
-      sha512 = "33accd6fe1f83fc47a34df038f4257571f42281a89f9aab2f54514443856b71aaa2ee81abe98331ecdbbf026a09eea31fb2c5eb72044347c54f51a6ac1e0bfd4";
+      sha512 = "2d53796e5ba434e2865beb5141f7e3eecf61ed0370036a69e0a3b76e55f2a387a5a2a2d9f116408efbab9a556d49f80d1b6fd64664e70bff871633af3d6c7163";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/ast/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/ast/thunderbird-68.1.2.tar.bz2";
       locale = "ast";
       arch = "linux-x86_64";
-      sha512 = "1e32c40cd198b51a5836c2ad9a6331c0b3028e57d62e5e057990a48ab80b9fd5bd1290a268da29dc5a45c61e712bf0345f85d0ca43c18b2236c0f4bac7b9328f";
+      sha512 = "263777508ad11680aa694edad61094de91bdd7e59a13e90797ac36e0f912a4e71b9d9035ac8963b9cf3dbdbd6f0f997ebe46112da95c9c3ef44c7e20831d88a1";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/be/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/be/thunderbird-68.1.2.tar.bz2";
       locale = "be";
       arch = "linux-x86_64";
-      sha512 = "0f86506a7cf72c75712f6b507fda6e39da9520865dea5eb4fbfdb78531dc88116d4e8227dd91e8f1fb4dff9ed3e4eb7e118b5a4dde3860ec00c3bca625478a21";
+      sha512 = "aea7e59cbb284fc668316c782b2b44eee8ddab572f11266d92f195a78d33ba7d9d9dfa2fbdd71e814c148a7fc4b1eb8629e5d3bc21a7fe8f848d5024aba967d4";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/bg/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/bg/thunderbird-68.1.2.tar.bz2";
       locale = "bg";
       arch = "linux-x86_64";
-      sha512 = "f25c07ee41767fc1ec9381291662ce5bf269971f3542b4c2427da7240c13cfe44f006b8995e6474309bb6330e21626ca7e3e7463452ddd5d7e0128b799f6f566";
+      sha512 = "72262afd5511f847e9170d20276b2f346540fe3db76760f86a1dd9da2034f56c6cd48d9071599bcad5e42fb0763992e04698ba2eeca91fe74b526c90811142da";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/br/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/br/thunderbird-68.1.2.tar.bz2";
       locale = "br";
       arch = "linux-x86_64";
-      sha512 = "c57c207922aa0f1534fd6925305effdea2f09ee83ddfe7eed62d30b91494ddbf6ade0c0cba2e7332c876e10e15593ad985deaec769525fd3a19b21d048383690";
+      sha512 = "1bcacf9f5d18591cbe3e13656ebea896098aa8f91c81f24e439e53848bcdc7ef8581510c2fa258105078242aed4d92ff87ccb5df891a130774d8f9f81852a895";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/ca/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/ca/thunderbird-68.1.2.tar.bz2";
       locale = "ca";
       arch = "linux-x86_64";
-      sha512 = "4fb66d8e9285cb40cf42f626d38eecabe489fa5311a25ce2e687483b6624819674b0b4a41f486a0ea98edbe27cea2f7f156368516f70afd4f78629aef93cb94f";
+      sha512 = "4be4e3924aab2253d96b4afa37e1c5ca7340da242c8dd6b3fd3de0262de6ac64e3a01c8bae078be2932954623056af2163635aec67b9decf28a8a5107c440578";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/cak/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/cak/thunderbird-68.1.2.tar.bz2";
       locale = "cak";
       arch = "linux-x86_64";
-      sha512 = "2c591767d09c3af59dcda7c44937f012cc14695a7744bca49d2b5788cd44953a85b8cc0005efa4db3daeb6c5f553ead9d15239af37b1c7686e5331cf9bb09ee5";
+      sha512 = "1a6f4b90626109a8c1edbb282c6a858aeaa6ca56df23f2e27a7e5955cca0c4e3d37d16c0df6c38a542efa73c65f162072069ed61afeeb626da37ae999106f357";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/cs/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/cs/thunderbird-68.1.2.tar.bz2";
       locale = "cs";
       arch = "linux-x86_64";
-      sha512 = "62d58fd817b235d8afea65212f527b99cf67d882a3fef592c2499881d659837ed90f5192111edef9b7d00e37ea5b1becc9fed00eb4af063ffa4ece160996a73b";
+      sha512 = "9dfb2e7057505959b9507ef23c118564a7ac261f45013318a547126149bc2afe1e4ec6baba88e53d267e82581bf966bc3d49e1cec636f538963f07749af4f44b";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/cy/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/cy/thunderbird-68.1.2.tar.bz2";
       locale = "cy";
       arch = "linux-x86_64";
-      sha512 = "7df64966340aed43c1411abeef18ade4891c2d64361d3952967529ea487dbccf6ec4d824f85a740ed4d54bda188acf9992ba9623a72c139268f09efaaa27eb89";
+      sha512 = "e21158de5d3fc26ad2daf0d0bebb7f00d4d599bb989fe187b2cea1c65a05b0b70678c2f395a33f331eee44a9835ff549d14709b901a3bf235467eb8e28eaac65";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/da/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/da/thunderbird-68.1.2.tar.bz2";
       locale = "da";
       arch = "linux-x86_64";
-      sha512 = "7bc7c0b44e981f74119cb19f4d27e260a2df53b9188364c367752ca4fa461b1c003ea58d4eb14fd9d9b64ab1cec5cbef6e68080da180ca6e904bc6bed0dea924";
+      sha512 = "61f023cea3ac53e3f037296403a6f7a14a5d9b11c5b9311f2214701d0b15607399bc280fff782d344d5c5c7da63e0b14792b63fd3bbd3c9a964162911154c674";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/de/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/de/thunderbird-68.1.2.tar.bz2";
       locale = "de";
       arch = "linux-x86_64";
-      sha512 = "6879addb03511e1fa18696069251a3649865fa2410b2503f8588d06e3ad8fe9d127ef414cfa977a323468e037f7fa06d7dbf306bb98608ecc21acedb68e2784d";
+      sha512 = "e0a4dbd9abebfb573a95c8ab6fe5a127a4346b241d2fff0faf5157c4582348a9323fd276559dae196c1271c104f17eda2330736ad3de529a0481d99e8d9cd2ee";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/dsb/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/dsb/thunderbird-68.1.2.tar.bz2";
       locale = "dsb";
       arch = "linux-x86_64";
-      sha512 = "ab82cc4b35e0bc9bca7611cc9b17cc383e7489f54e976074d34deca5ddf83d380b85ef3db5b35611d59500ba8c421848ca9d0e4e8dc4f8dbbd0b9fabfd13eada";
+      sha512 = "eee3ace1ebadb24917830500b578e4595d742f9f63f8b47790dd779e4d8d5e8ebf70e83d1acaedb4ba8c13c815af206ed197cf1edd24b3a4803f20e03c50882e";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/el/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/el/thunderbird-68.1.2.tar.bz2";
       locale = "el";
       arch = "linux-x86_64";
-      sha512 = "b8aba262bd82149ec9213d0a307ca6579c64b7afa084a251f35efb68384df55c220fe71bbef1741514ddd45c284e669fd4062ce5202f9ba91622b88dd48d5304";
+      sha512 = "24a81da1432b809ce89390c5a362070fd00005c2bfe41b80026de0c585eec2b2424eb9317f21476ebb608b702e12bfd8abb6cf72b5087d6138d05b4deb0d6146";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/en-GB/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/en-GB/thunderbird-68.1.2.tar.bz2";
       locale = "en-GB";
       arch = "linux-x86_64";
-      sha512 = "b16a859480d9cc2f2ae2bf644bdff72e5b272a91cd311684012b4f364f7a06742ceac37a1821cd37e5749e6bc7c12b737e35f226c0694710140b154d931d5610";
+      sha512 = "a84bfc625199f9265b2faab28793da05972bfefea0553274bd060008a650374280f87aed04fe3ec5f288b1d70bdaceb3edc850a0800dfa4a432e32604d4561e2";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/en-US/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/en-US/thunderbird-68.1.2.tar.bz2";
       locale = "en-US";
       arch = "linux-x86_64";
-      sha512 = "3046e6826e5df839ec1e572784bf333f72c5deb3dd472a17f0fdae5ce33bad3980a7f39eddaf99e680084053d66dfe83dace788c392ef027116f03ef49e05d33";
+      sha512 = "5cb1e3d3781e18fd171eb4c0c9dbafb0e03bc65ddb6ed8cea16a397e52063486ddd20b7d9a7d8d3438a2c790294f626e44d4f70f3da88a1c752f9d11eda1062d";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/es-AR/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/es-AR/thunderbird-68.1.2.tar.bz2";
       locale = "es-AR";
       arch = "linux-x86_64";
-      sha512 = "8e7ddd969487ec21ec2b4ad50e0757595d05f44972427d6c7243da15a433d16b14dcf6128f9ef96711bf8ac5353df3c3fb7a844a8f69ceb3761b023b22728f7e";
+      sha512 = "de6c7aee9a7be150e1f05ac3937d1b3bc91f81bff6a7cf379ccd44f7250df4c24640f9ef2d45cffbb878f5333d5e225802a521a136c6daa54f70863e75dc3637";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/es-ES/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/es-ES/thunderbird-68.1.2.tar.bz2";
       locale = "es-ES";
       arch = "linux-x86_64";
-      sha512 = "7e59701093cd6c34498b9439d50bb1d03a2089366e793ef3d205dedeb14427d0f2306d18c5c0423a3a7d349006e3986d2c4977a996b3ebe3fed5d79d4a00035d";
+      sha512 = "c48462593c74c5b84c77454cae6f1837c658d944829aebf2d52c5b000144e47ab91104d95e396f5f3fa3fc71245bdee6ac9353433e2c821651d93323da2e68ed";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/et/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/et/thunderbird-68.1.2.tar.bz2";
       locale = "et";
       arch = "linux-x86_64";
-      sha512 = "851ed5a2289682a658eb69dbc2e5bab05199b08a3ee53a5d57bc8dbf0bc7882170697b1b382c9abc6f8fd6674c132bdf83f2b05aceeb4edeab57eb510f95f64a";
+      sha512 = "92257969810226dc2df5e0e4f03c49c9085ad9d35e34e6570917d11e422a397f90a197356807b9403e3f7baf807736c6824597aec4f919943d175ebe7a7414ed";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/eu/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/eu/thunderbird-68.1.2.tar.bz2";
       locale = "eu";
       arch = "linux-x86_64";
-      sha512 = "b006a9d2ca2510ce975509fa505200e3ad66dbc21a3e029007b01b60ea0021c34056b5972e7610ffbbd1d083e70745328ad36d7c64d97fab9973ffe2458d7c94";
+      sha512 = "9ecae4c29cb91b1bbd3b98c3b5bc06ec078c290fdda884224da326260b7a7dcf0ca8b7a85978df7a4dc6cdfabea33b82b8b537f362cbda075d80f1b12ff75e1f";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/fi/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/fi/thunderbird-68.1.2.tar.bz2";
       locale = "fi";
       arch = "linux-x86_64";
-      sha512 = "c08b0567e22048a36ed6838464af84867cf6119130a5c1aa01e093bc7b564cc5d12d22bd530de6aab4e247ffdca1a3757b22dbe2be65edf846026733a8ab6cbb";
+      sha512 = "428d38063b64c9ffc3ddb792389eee0d685fc6849cc8988a52d99ed40fbb92b569a1c3605ea770dccb9c707578a13e0f69b3df0b87f143dbc74661fe31eb0935";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/fr/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/fr/thunderbird-68.1.2.tar.bz2";
       locale = "fr";
       arch = "linux-x86_64";
-      sha512 = "0dc66c2136f6bdd0d11d450603f13f9c3822f3a50ecfa0d8f0173475243ca145dd1082fac9f8b9a25e7e6d4e0f19cb127510c40c86bc721074b301536aa114df";
+      sha512 = "11a0067ef7d5766596a171781936933d9a772bed7b11c776483cdb680e92d204af350e2a88e678460b11dc1560bdf02650ef7414f818f545c2c69872975de311";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/fy-NL/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/fy-NL/thunderbird-68.1.2.tar.bz2";
       locale = "fy-NL";
       arch = "linux-x86_64";
-      sha512 = "685f664ebb6545f85d52604ea9e26477ba7ab6b36b2cb26fa81caccabe42e99c4cf57de40ce0615e830b0199b1317764e90f2d112fde42344606a39eaf454c1c";
+      sha512 = "ff8057b60f0ba95b6740eac51a97be6ac28d6e66394c7e6518e104e9d188e7e63c14b57976635ec91f4a2be5a31957aa8d76aa77cb74b4afc89cefa5340f9f46";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/ga-IE/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/ga-IE/thunderbird-68.1.2.tar.bz2";
       locale = "ga-IE";
       arch = "linux-x86_64";
-      sha512 = "ecc63d373496bbef6992dd619d637956ce9d753f2eeadb0b2d45d11c11b71e9018c33d6deed7bddb1781285949dfa8f245b99d881126a8076db403e9036ac39c";
+      sha512 = "0f5ba3323cfb080e5fd0279bee06777b5bcdf24deae75f64a075605271121ba816d73b393f4d9e141d1cb655dfdffec79c9c524fa9ba43d51c9a5a064ab696b3";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/gd/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/gd/thunderbird-68.1.2.tar.bz2";
       locale = "gd";
       arch = "linux-x86_64";
-      sha512 = "9cc2e9a105b2e1d3410fbde8d06c3340ba2d50ef8790b31c928385607baa8735bfe02ff6010315c1068d7585ac94bd9fa002cdc27c30007e6be44b37a6ebb6e1";
+      sha512 = "02b7ea6641a5aff2ff8d5777f734363bd2b58df320bf3640d934e465d81bf6f7ce6851cd5f39ccd9408e8dae9935a6d41e0f14e0a46541e07b7fb6de388acea3";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/gl/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/gl/thunderbird-68.1.2.tar.bz2";
       locale = "gl";
       arch = "linux-x86_64";
-      sha512 = "223c36a2ac4b02e991b90134deb0ac6d2a18d77bf0e8b8627b0cc5c0af49e0d9b10b06c05efb31b93aad90a75792ecf4f803a2fc5471595612697f92e1d3aaf0";
+      sha512 = "736906788b43b17aebd518dcb6dc9fcbf563aa82c2fa7cf3372e49b775e277385a9f3f392977c1e15b467e04e94a87a8d33bca70cbb3db487f93b2a7c6eb6577";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/he/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/he/thunderbird-68.1.2.tar.bz2";
       locale = "he";
       arch = "linux-x86_64";
-      sha512 = "865fff7acc60d6b4c19bda1ea38e532e96e0cfde18c441970389c34dd1e6f90f635202f4d98457d2373d42cd47cb3462b2ce0a3d7a385593be654edc54f2b756";
+      sha512 = "188fd42bc49f109603f88f91592f5ddc51585c7dd926e0b48c8a23b65d03941bf06b058ee0d76cf5ec084ea91c4e2b97356ba0766509b485e43062475cfbbf29";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/hr/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/hr/thunderbird-68.1.2.tar.bz2";
       locale = "hr";
       arch = "linux-x86_64";
-      sha512 = "34c410ab7a1b16c2c172a0c45fcf69d9e2b4462f98f926c391b71eacac351162dfb55f29728627ed2fef28ef7ba40530b899d637690926297e797a3a2be5ceb3";
+      sha512 = "dbf9d64750e5e040c107917c8ccfb2b15dd606a56ef1a49fa42c2637e60d000b19e00bcb31bbfaa3d5e98a12b9dd85a7d32370c1316d0e8cd22e47ed7d6a62e5";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/hsb/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/hsb/thunderbird-68.1.2.tar.bz2";
       locale = "hsb";
       arch = "linux-x86_64";
-      sha512 = "f885d2b366fdf1806dd8e882fdabf8994e56471cf01cc0c6ef6d1e1d4972186dc8ec5d35b18ceab8f7982d45724544f4f20afb4621499d9543eb98a3d87a9e43";
+      sha512 = "6bf7fb30dda6c394eeca8620d699dc7ad66560da334a612d35f12c31ed30e551e20af0f3199c04acf820401d963f4325ed962f9fa66b3014377396a69188bc38";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/hu/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/hu/thunderbird-68.1.2.tar.bz2";
       locale = "hu";
       arch = "linux-x86_64";
-      sha512 = "e66ac6ad21527936f65e82be605d061b9b93688e94ef35d85699e2ac03d639e00db07d113071af08f11ac1742d811d66048e1d6de4ecfc01e25e325788fdc208";
+      sha512 = "ea44db59ab75e2bf9fba9c15c80bd764d1e56927acadafb97b554808822a0ff56738d9e0789c482d4ae46c4f71e9377ecd4e771a0a56a0ccb91227e5db97f4d8";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/hy-AM/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/hy-AM/thunderbird-68.1.2.tar.bz2";
       locale = "hy-AM";
       arch = "linux-x86_64";
-      sha512 = "fa959b64625773fdca62414269f1b3d0eb369d1e4d3d45b260d4ebfc367a156f70bda5b13d30a0fb4d576ff96bea5712edde51eab62db211fe636340b73999e2";
+      sha512 = "31c335a601dbd28cf8ce1cc537b7eaf2a27fe294da8714a16e6bc39efb1405804037e583b4157765fc884b043c829f41916237dc16a5977f61a60f31f4cbf4ca";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/id/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/id/thunderbird-68.1.2.tar.bz2";
       locale = "id";
       arch = "linux-x86_64";
-      sha512 = "b20294eb413344fc550200ecf6780c79a919e9d4498bfb97c660cffc14ef18e1d38ad5033b6ecca703467f832c40d4ed4022e335cf3e28e12b43e7c6321fc1a5";
+      sha512 = "4aba1fee101b209637da4d25d0f941ac75d6ee18c533e4cd238d66834396d045b1d5cd2f3690cd7fef86eda996fb739ae0721afb1fcc2d9f8bf7d176e93a3ca2";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/is/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/is/thunderbird-68.1.2.tar.bz2";
       locale = "is";
       arch = "linux-x86_64";
-      sha512 = "99c70cf0baed763feaa41799a51a15ecac4190131d74996101b00e99c2b4b674cdcfd0896573bd5fe4e22a25067f6c0dc3c19ecdc2706e010719d19f97aef20f";
+      sha512 = "7d3659b15486be03c797c9ae35ad805a14e6e24c863a9f1765f7f1d8bd4687cee1b73cde64becb0090a3cd96b3ecf908d6423051802bc6b14bba2f6a032eab21";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/it/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/it/thunderbird-68.1.2.tar.bz2";
       locale = "it";
       arch = "linux-x86_64";
-      sha512 = "b711ad04c405b7cf0796f242bcc08cb5906a8b4fea4b2655251b135347a4539e974606f88626093376ce16a11995d23c6dfb16fbea38842a0b9dbcd8ce2a93a5";
+      sha512 = "c10042d1efab7d58287ee9ac609354aa4c0737a29f0edcd75f1ec2f5c263eef09e062ac6f1732051f2a0d9c49a7c0ac853d6fad2d6a28d70a0f83c56c2e81dcc";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/ja/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/ja/thunderbird-68.1.2.tar.bz2";
       locale = "ja";
       arch = "linux-x86_64";
-      sha512 = "bad79952ae19ee63892c357ca2e55e0ee220532fa2d28836a15866f7549c82448196ddb51b91eb2abe75d87188fc1139c886c24f66a557f87253c843622fad64";
+      sha512 = "97470afad5bb61e5de097ee30816e87d2d07f56174c1f0ca16056cfe5fec17d0203c9ae218e381156c8af3a8908120c65927377b243870c33c42b4f28a46bb12";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/ka/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/ka/thunderbird-68.1.2.tar.bz2";
       locale = "ka";
       arch = "linux-x86_64";
-      sha512 = "f129b230d2572b25e289a7b8c1f1b4be71a8f57b639d0264cc50068a2767af8fbb64ffc0c4ae7d50cb489015fe9a810e34682cf351f6711d40a333c2fcbf9493";
+      sha512 = "729ee8955df36b7405ac23992366d55aee2b7df1773deafac9d98167e0e3b7e8fef3033523ceedbb8ae78ecf512546b9f31e7040c7b7bb8e74b1c58ba8958194";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/kab/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/kab/thunderbird-68.1.2.tar.bz2";
       locale = "kab";
       arch = "linux-x86_64";
-      sha512 = "2346f5acab924faf1eda887f29777dbdccd4569a3163f385dbd3ff8fd7be9767df4c19496ac7a550426784a04f1cea6a4370288eb8d12e3cb93abf8b0726979d";
+      sha512 = "fc85961f34b0fce75d4e7267fcb9d277c560c3a2e085d8ebd8a42391fc4c3d3c681da95b4e2f07c4a1c5c77ac80ddbf73bf9f50a54b717ca5260e8569786768b";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/kk/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/kk/thunderbird-68.1.2.tar.bz2";
       locale = "kk";
       arch = "linux-x86_64";
-      sha512 = "12a7dfe909bf22a2a2906cd749aa409e023a777defeab4a28d4456e76e84a24d10c8a6cd1dfe54371b110acbb04c89c3259341ebd6e0ad497d175d1f9eb8c871";
+      sha512 = "d2675172bf22f10bd9bfcea55affb557fbd3391255bb68d51f02b4b3d43c5266c4067136623ccd5f9a136dd405d6551e0b8fa7326d3d2f013507a5a149874760";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/ko/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/ko/thunderbird-68.1.2.tar.bz2";
       locale = "ko";
       arch = "linux-x86_64";
-      sha512 = "7a3ec307a546c9adbf56a0b41c7b900edb76b0e52a773b486997c1f294abfd7262208a9717936e4e6ccdf109d20cdacd4cc5b4aefec30e82e23c6080154174e9";
+      sha512 = "c23f82c6d4d21826960386f69e25959fd3275086ce7cdab2bf0be8c9e38fe84b248a754b4a4407c6944d213d1c3bf46d4d39c1db5a5571b39bfc9907b9987d36";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/lt/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/lt/thunderbird-68.1.2.tar.bz2";
       locale = "lt";
       arch = "linux-x86_64";
-      sha512 = "3f0cbd3e185594fb16694020788b22aec01c12682aea86ede1052d766da797b24b9b99b8ecb44dee008cfcd7a10ea36e7e1bbd39842fa416b8e69eea0bd831a4";
+      sha512 = "0aa1de498999f77202f9c0454a4b1ce1382152c350e884f41972ed46aa7b678bde8f1783baf09588619f52fffb342ae6bc2fb406c7fc1d875429fb1ddfe78d51";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/ms/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/ms/thunderbird-68.1.2.tar.bz2";
       locale = "ms";
       arch = "linux-x86_64";
-      sha512 = "cb70f35114b3fb3c0324b80ece639a4bf733abe15b74bf0f04201e272703eecdffe66a2cd50e66d986332b40d3ba7dee04cf7624cea48e9925294437def77853";
+      sha512 = "2b73739878ed7503e5f373e198587198e7877f68a859faf189bdd607803d371dd739a1e5966871a808af3ec36d2843bca3e3f15acaeaf980c42d6cc41c313f47";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/nb-NO/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/nb-NO/thunderbird-68.1.2.tar.bz2";
       locale = "nb-NO";
       arch = "linux-x86_64";
-      sha512 = "3bd4914a8b0cad71622a79e34d182aa7c1aa115780980c29f732454ec219a19ca4d1af3f61693595842b27cac7c64138c094dbb13b0329950d79ef8674ea610d";
+      sha512 = "2ea8930f0bbe8c409fbfd050cdb3470b7ae54977dccfca3abf531be87bc2c1e415524a24f9ba1c80997d5ee7deec58add57207f221f4e549cab1028c9c928b9e";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/nl/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/nl/thunderbird-68.1.2.tar.bz2";
       locale = "nl";
       arch = "linux-x86_64";
-      sha512 = "3335baf0974932247e73704a5272d3bb4b182908a76e9e3e0f15bc0c40fca7763a3fe1f4303b3f3374a0f758bb00d6639595b8cfe9c03999f3bfefd8b6f0153c";
+      sha512 = "c3e335c37b1c8fe2d5594442c1ad1e4f19de7eb75014cce14c98dbbb99ed485f856160fa1b70d448170246eab1aae8c61efcaeef9197764f96b7605ca0629872";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/nn-NO/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/nn-NO/thunderbird-68.1.2.tar.bz2";
       locale = "nn-NO";
       arch = "linux-x86_64";
-      sha512 = "b9c93af9d330bec6f7182163fc680161a138a99691897263b74e81d9a30c6d892c4639aa28d0b311ac51800b72de9e092065ce03cd7683b86bd571c7e394a49b";
+      sha512 = "6c42c854e531572747f5fb3b32263bfa2a41d2a5357981187f9aced1698aaa575de31698f0cc61bfee286328f7131059ff3e824609c91e024e681aa6ac33503c";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/pl/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/pl/thunderbird-68.1.2.tar.bz2";
       locale = "pl";
       arch = "linux-x86_64";
-      sha512 = "3f66d17f0e231c608b1f45dd51cdb231826a3159ce188e9036cae8f45486d38d95d9878429dc1f15a90df3a91069b4c4c5d64ba9d35ca071cc7c1383d6c89239";
+      sha512 = "82b051f269b4ae7f3e5a47365f7472c79ddb9ce103d0ab009b1bb279572db26a9e146b373fa15e312f384889666d43244cd7d9903e0ba4ec875e7c0165e36800";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/pt-BR/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/pt-BR/thunderbird-68.1.2.tar.bz2";
       locale = "pt-BR";
       arch = "linux-x86_64";
-      sha512 = "dfa439f4decb4bd22945584772d837acc79ac9227763ffe061a551d334b4ab5b8479516ece0c32ae5d7b05c7168c7ab32b390a83edb61f5d33e20cad965e6b75";
+      sha512 = "33971176df6f8e9ee13a4c4d3545f6d27a71e429f9e398fabbd873573d7e9a635b0760f6eeebee4a6b384326baa97231f16cb55aef89db37381341f09674509b";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/pt-PT/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/pt-PT/thunderbird-68.1.2.tar.bz2";
       locale = "pt-PT";
       arch = "linux-x86_64";
-      sha512 = "79dcbab7997b1610a33db0654d5e2a831e63dc1e5be7794105bf3d9739d749b75ee56a9892c112d1da5fa5c5bcd76b945b1fb7532ef2b075f1c09706abe64165";
+      sha512 = "fdcd0d6894c9146f8b13c8bbdbdf48e75f37d406d87c11bf8750a4d54dccebd036a01bf448836ccd87e865dea22f6a1fa64947f2eca42fc0c3bcc94ec1a9972a";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/rm/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/rm/thunderbird-68.1.2.tar.bz2";
       locale = "rm";
       arch = "linux-x86_64";
-      sha512 = "e79789f61bd59fcad82e25b62e4a324476d48297e826118352f9a8cbfb3b6807cf565fbcdc49fb1c90f22595f5d5e9b41c67b994d83a15f0bfd8b98645552b35";
+      sha512 = "1fd88aa7d25a94633ef54ec0fac56230ef2f84ee602126188b702c2d8f6d98123af3017bb67d90b7005c4dfb14f931bdea6a2f9a8f8320b137e8d520552519dc";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/ro/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/ro/thunderbird-68.1.2.tar.bz2";
       locale = "ro";
       arch = "linux-x86_64";
-      sha512 = "77e7deeb8e0fb2d77e7a672d0ef77acf171b602036fc14f8685c3b247b42d953dc18e816812067d025f17ec64daf1895508c11ce27de1f55cca7474377eadb6d";
+      sha512 = "f30664cfed928a58d48a01d7f4d750ec7056961345e630b90c5a9c7c9349dd4e07f33ced38411caf934f375aaaa56f085255ce337c30467d1d0d77be43f41364";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/ru/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/ru/thunderbird-68.1.2.tar.bz2";
       locale = "ru";
       arch = "linux-x86_64";
-      sha512 = "74993af15f9afbe5034966d2c5ed17d1f1d43a47422acd7e671b4cbb8176ad845b1bf26d45d81a05e6cb4e6f7cb1be0dcec38d22ec4ef82aca45db49a22de1f8";
+      sha512 = "65a9099a1a8ff89084452a3348a5a10fa4bca5587c07f69906187524bb279efa7a53dfc5d695c708863fbb8d0ed5d9545ad22fae3587f784f0c760b3ac8a9522";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/si/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/si/thunderbird-68.1.2.tar.bz2";
       locale = "si";
       arch = "linux-x86_64";
-      sha512 = "a2feda066e1cac0e3d4e9ae5837cae50ec864190b9620694817eb7659a1292b488b820aefc2c3e11393ac52934827c368d379f9a74babe53dcbc48c447cfb538";
+      sha512 = "897003ed270026e8fc39e9eb5bf28351628a68d861c9443f255948c9fb5ca648b95a5357772b24eac5e23b7d60aa6cd59915d53acb3127855579a1b1aa223206";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/sk/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/sk/thunderbird-68.1.2.tar.bz2";
       locale = "sk";
       arch = "linux-x86_64";
-      sha512 = "ecf370133d0fcda81c9caed13f5307bf27b50e85f255a5c13cb37da4466ca60cceceabe8463dbec3b2e4e7349c92c759803eb2ec01448dce1778d2bcfd2d9fac";
+      sha512 = "23abbcbfe411251de5aa809c3e0c514e443c32a78d4a22110e038c09823f300294150c1a47e2c78e36a6b68b422a1fce7156a60796e5b496a286a35bbaf0df32";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/sl/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/sl/thunderbird-68.1.2.tar.bz2";
       locale = "sl";
       arch = "linux-x86_64";
-      sha512 = "2fd49d0f88c145ab65ba3887363b969da2b6ca141de373fe7b3fe95cb1af27cd4fcc1e21b146e241c312862736aebeb8ddf813548e7e5e133188eaeb94933124";
+      sha512 = "1a8cfc4cc1c72686b8a1aed7b7d0505e6436b3fb0828c71e24a40e657b51bc23ca4d513563dd8d19481663ce8f0dd92424a8474a7e234b043409d19d7e816a37";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/sq/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/sq/thunderbird-68.1.2.tar.bz2";
       locale = "sq";
       arch = "linux-x86_64";
-      sha512 = "4adb9557d053c8485dd2abb89285c3559004653d4200025205758f54bf349d79f4a1db8229af5a2fbb7598554e47ebd7f6b1823f3a1cd0bff53a6080d17ed363";
+      sha512 = "1ce06c098edc79ac555740b962fdf31e092d25f83f237ecf218fce2c69554ea405b71c308e34512aa071482ece7da7a35b2173fd77bb98b93e668be6c988cffe";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/sr/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/sr/thunderbird-68.1.2.tar.bz2";
       locale = "sr";
       arch = "linux-x86_64";
-      sha512 = "4132d8b2470b50d3565d4ab32ce23eae77874b6cba8451c06a10cf5e10d0f1d03170004985d61cc9d7ce4f1c5c31f017b7ed8392ac070e63227d996b0d9cabbf";
+      sha512 = "0b416ff2e828e6e3ccf704fa709d61ea83b1f8a794099f21fccba9c6a0b6243ab6099b27c9b75b3bab4de4d2ac7ea6e3e48d5aea53d52654251f7b31724a9106";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/sv-SE/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/sv-SE/thunderbird-68.1.2.tar.bz2";
       locale = "sv-SE";
       arch = "linux-x86_64";
-      sha512 = "7d24c7ab6f7cb5fd6cfffa21b1d55040a626109ed2cff7859dc8c28b78b2dfc40b7b3c9a5ed12aafbc15368f294990a35d172bfa69aeddf8b65505f65f38898c";
+      sha512 = "3c3c666733fc477f016db995048570bdd38298c07cdc2dca6e51058d0f7c57a376cc13bd155b70b2f27d956d126c8248a518d994c3134533c0c565e138462f96";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/tr/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/tr/thunderbird-68.1.2.tar.bz2";
       locale = "tr";
       arch = "linux-x86_64";
-      sha512 = "17393c5c522cb0fb6de9c9fc13a2ed0743f995cb51d852ebffcaa03e59b39d93c2137e62aadc70131bc8fd61f2d6c3c70baddfae299e2244109f35b4f7443572";
+      sha512 = "52a82ef2b92ac99fd2528ba5cab79e9d84ffa18f6b5dc36b86653927e9aead4f43d1148e05840e5a0712579143063fecbd0ea73d425d4a062ff7090a40f111f5";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/uk/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/uk/thunderbird-68.1.2.tar.bz2";
       locale = "uk";
       arch = "linux-x86_64";
-      sha512 = "e8dad1bfa1b118141e65198014cc405a3041fc552cd1bf4186b22877433805357fe39a5adc6cdb9b9afaa86493442bf32ee73bf2c2859f8ad535c7996744f60c";
+      sha512 = "9e5196da5165847d07e7bd9e5a7dcaa863d56d49628f02c9682c9323c078d8c0b1d361b89bfc4205d8bc0458b69c0e93c3acff14531e78f26228d7475817389b";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/uz/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/uz/thunderbird-68.1.2.tar.bz2";
       locale = "uz";
       arch = "linux-x86_64";
-      sha512 = "5a99a2ec1539f452db613f7fef10d180bb57c642e0098ecb234fe03521f1ac9c781cce50eb025d8a5adae280b466dbcdbc08be08a0106c6d8ad99ff250eec4e4";
+      sha512 = "47204a2b2866f0cd35519ad10b129cab3bbd08cbc7c3931c82d4b9855cc9dcdc4516204988768603a2b5db36380f3c5d1ac65b45f49723bf63a90e7b3a04fb58";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/vi/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/vi/thunderbird-68.1.2.tar.bz2";
       locale = "vi";
       arch = "linux-x86_64";
-      sha512 = "fc39ef4d2bdd5791cd8661a522f74b2a1f9f3b534968f10b3abfaaa287a160d01debc56c9cd416c35e50b38f80d2a1b5ba10f4134e9fac3ac32748e3891f4026";
+      sha512 = "85ae60e935d4d72815d6daaf13df8b37176c8ee96d2bf3054d678a1cb1c6bab2f9d42cec23e1e30c886ed7c60ee3cea2b23d89834c2c56fb58f8d38c50e2bcea";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/zh-CN/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/zh-CN/thunderbird-68.1.2.tar.bz2";
       locale = "zh-CN";
       arch = "linux-x86_64";
-      sha512 = "96e2cb653a93d788a7e721bf6677e7dd50ad67e4e173bcfc23dbf190440a35ec2349241adbe7bb1a74c4732f3990a15636a0563448cd90b7526c06bc106d083b";
+      sha512 = "c68690e97d0f75ca537ba2e17b4c25f13cb61e3f16b3bb3f31eafc5164cde856db39a157efbde60821bab357c42702b9bf67aeecf586cd4fe59980f95f874dae";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-x86_64/zh-TW/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-x86_64/zh-TW/thunderbird-68.1.2.tar.bz2";
       locale = "zh-TW";
       arch = "linux-x86_64";
-      sha512 = "c9d720e70d55998343c4d20257a0385e3764da751e57eb992d7ddf2723f565099d6e8c880ec009f9ea71609ddbf172a8ee7f82e603f42529388d0627e882ce79";
+      sha512 = "9872c27885cb02ebf30e4fdefa67bb3a8373ee7287028dd175d31243460ec9fcd5521c46aea62237f52575438ba09f65239f076a385bb25bf8cad824bac80369";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/ar/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/ar/thunderbird-68.1.2.tar.bz2";
       locale = "ar";
       arch = "linux-i686";
-      sha512 = "79e4d01a88156ddbc1db2afd10b83e6e069a69df8cedfb0e247706aebbb8053ae68bf44b0ab1849e859ae15d8a6332c4e795033ce7e3385210cf9c12e4f3c37b";
+      sha512 = "fc83ab8ac5d04306e44a6d8a22c2df4da043b34a6902720479a7c67d612388b989899309c0a14e1a1b48d1e51d9ee5a373a0b7f8d338743f85bf86e1ed169d45";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/ast/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/ast/thunderbird-68.1.2.tar.bz2";
       locale = "ast";
       arch = "linux-i686";
-      sha512 = "72f4ac14a13e364e4ab66d9659845abd4be47f07311cc79d71e05dedea1aa796a8e6d5772faef836e2eae410c1f8ea2b7b1bb460ccd60a0cd2bc7d48f511cd2b";
+      sha512 = "e58ae62fd77f09eba2bf465da92075fddb8494938d823e610e11ddd0159744c321f5b3af520c14a3e1aef4800433ea77832586024627f24f235402323ea8efbe";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/be/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/be/thunderbird-68.1.2.tar.bz2";
       locale = "be";
       arch = "linux-i686";
-      sha512 = "aaef151a1ac5b0f4adcb1d708925f5d6452f04fe3f73617bd2a5fd0e2a54e48229c9fc27ec48d5d9ebe8db9e1925b2df7542cd543cf9f312ea7e65ece10d44ce";
+      sha512 = "9a41693851bf0e526f2e620d63098f0a86bdd64c68878ccc90172610a2e9613945143bf1615e771a77b79bbba518438da4b064e51d5cc71b7d1a41cca7af52a1";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/bg/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/bg/thunderbird-68.1.2.tar.bz2";
       locale = "bg";
       arch = "linux-i686";
-      sha512 = "28c9f71d5674a21785656309f40876917c27d979f082269f8b32f1600664fa10a3689abf856aa391cb42776fd2d2af18731e4af22fb1c5e75f3616c44772e54f";
+      sha512 = "6b474b536090c0aded4816fc1fe57c8be5ff25c1e7ec38e2e42557631f9decd5c7b21eeae34f7d4cee1f011d54d7f80cbd8ff0bc45cd69c4ff59ab9593e9de09";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/br/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/br/thunderbird-68.1.2.tar.bz2";
       locale = "br";
       arch = "linux-i686";
-      sha512 = "08d2e1186d18f3dd80282597927c7c747152d13d2511eea5169b2b42eb4318a817261a2518509f8b26ac83d770d0e70e3ca0521fed8c3f253b5e6f211424ef6c";
+      sha512 = "8ba4dd6cb8d758d2eb72c55cb39957d31d7c2f0090402036cc736712466c74dd1876fd6e249df49762f29ef12de95108635b9e43e518228fb3a91f6445435055";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/ca/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/ca/thunderbird-68.1.2.tar.bz2";
       locale = "ca";
       arch = "linux-i686";
-      sha512 = "d6c0a548b4eaee0c0ab8f7f03e3cf329d353f7e0d2403796b7db8f1693afdcb8454715e4d0e0d2e1f074cd816b2c9ec9be5ccc76b4d7f0d00f8615bfce4f193b";
+      sha512 = "882f2e043db928e471d5467abc0e02ba3f8269ac4bc4bdc28fc3291ccd65c882ac90fb26e5ed446fbc99bd84dfb02dfb945a742b637dccd32f70715bfec762ad";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/cak/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/cak/thunderbird-68.1.2.tar.bz2";
       locale = "cak";
       arch = "linux-i686";
-      sha512 = "3bd32854eccddf411c294bf0dee5f3d945a1016d1ede639ab8c1e2e86ca97b9866f1e4149f1fb0402fe3ebb148e8f34f7b12ede4853c6cd2edb87d9e822d1e27";
+      sha512 = "387d777191ed4d4f372c2a4483c6ad84455f0f8f968fbcda24c72b42f8c08cb594c8a7c176f311b304d294775b7e4ab1f1bbb4c915ccbaf82d8878d12bea3f1b";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/cs/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/cs/thunderbird-68.1.2.tar.bz2";
       locale = "cs";
       arch = "linux-i686";
-      sha512 = "33c87e9a016097991fdee92d5f8813b4cdeab355ddd5d65d25a017640bd50dba94d5936148e0873ea596fdab2e214eb70bafeb5edb6576397ba300eacbd873c0";
+      sha512 = "f561a63ddf0ceee0dffe4ae65634fce2796aad8870074fa7772b45d9cc2f9ca8b9364ba2164b0c27560913edbebbdb3c3f5925f5c130c2d29c4ef0aa2336ad40";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/cy/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/cy/thunderbird-68.1.2.tar.bz2";
       locale = "cy";
       arch = "linux-i686";
-      sha512 = "f28f46b5d8004ade5b91e3fa10659ab87c85f33faef90c534a5c4c0680d11dc0f013abc28003b1a7111b4f67040ba54a4616c85cf9c906e52048ceaf6d9de7b2";
+      sha512 = "56790710891517a4e01fc39b819732991cbb584fed1c4a619b478197416c8190e116d25fb3e06754b947a13b1784e7b655fc4d146c25d24aef8662eb3642811c";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/da/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/da/thunderbird-68.1.2.tar.bz2";
       locale = "da";
       arch = "linux-i686";
-      sha512 = "21eafecbc13e8f63f36386a64fd947ca566ff6878e96a6ccbd124e1020a62ecede74f8578b56c66b13ef63a4197f527d406aaea6559b833017bb3e1931052dfa";
+      sha512 = "0e0e7dbcce8fb40858532e4f71ce6687433b8be919416fc171df319f61e0dd376d6520324326b7d8a6b9abe61f548f9e763f62cfc4aef372386e8cc6fe9ef70f";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/de/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/de/thunderbird-68.1.2.tar.bz2";
       locale = "de";
       arch = "linux-i686";
-      sha512 = "5c7c528fbff84823ffa46300081f2d5352bfc5316af574d39e020ca53e9b61b1c5784ec7b863fb095645d908ca18862610babf31f7e094d1e0280ce8069573bc";
+      sha512 = "322fc8b9d56200faf1086ed82e09de92cfb23051e5fcdc8cdf64a50173f729c332d36e417db9c421032905dc308bc4f9c01c61adaaef05011bcb3e29d2a35793";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/dsb/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/dsb/thunderbird-68.1.2.tar.bz2";
       locale = "dsb";
       arch = "linux-i686";
-      sha512 = "f18ab27c8bf26e2ee2feb2007cfab28622c9df0f03facb20f0ee581d6bc33c67227a2422f9bda7edd5cec8fc1ce0096764e26d35262559162a3a37481a92ac3f";
+      sha512 = "334aea9202c4e22d0aaa941b1d22d44053c79b8e2459635c7386e635cc6809d5f52ca6574450d46f2c2b728ad0ca8b3e4902ea56a34eb1dd0d026380925d2f7e";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/el/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/el/thunderbird-68.1.2.tar.bz2";
       locale = "el";
       arch = "linux-i686";
-      sha512 = "f3fb8cca78a51fa0b855c8e112625af364b59a6ef2c05c7712da6451790a8749f26260aec716943a785c6006582977ebd950f09cfee8ed9041a875f9ffb632f7";
+      sha512 = "05601499871da987e3a0c97e6b0dd5088f7803933eadf969e509ea726c963b5925529963a4c86d5f8fd67f665fa3703dfd3a972f2ddcc55413f90e90fa251dda";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/en-GB/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/en-GB/thunderbird-68.1.2.tar.bz2";
       locale = "en-GB";
       arch = "linux-i686";
-      sha512 = "5d53ae6575e6f3580dab921cc2ee11c00834fee39cd321c906b81103fa14b82e4e129d48642aa9b857921abb11a6877b774ad685069a921d417fd93d25ab2198";
+      sha512 = "81e518e201f09ab41a13b7db0d90fe50a67a06ac2ac1451729c4ffdc34adf19d01230b87c6d5971b3850a629f5b5f2ed17e61f82cd2036cf1658699338fa01da";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/en-US/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/en-US/thunderbird-68.1.2.tar.bz2";
       locale = "en-US";
       arch = "linux-i686";
-      sha512 = "9a4ead1f16785db8778ead96eb4ed21c5d52e9d3669d2d3bbded0d616e6b57d0649347b067d48437b769c51093627b47503408aa109dc899d62ace8fed83f62f";
+      sha512 = "c9ddce02de8948647afd43d1b471690d969f8b556f0f2719246f64cf6ad1bbff1eef79cd1bf0c66a2208f15abba9d22849688fe12e5c5adf7f011c6bed06e3be";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/es-AR/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/es-AR/thunderbird-68.1.2.tar.bz2";
       locale = "es-AR";
       arch = "linux-i686";
-      sha512 = "15e85f3f51409fac915b095310158a5313dcd82f66470c85874e4306f1efa70e63bc4b39b615dd8e1eeda22b863c6fe0c5ba15bbc6dd94b6fb4a0859f22ceea3";
+      sha512 = "503dd315a5b8e64aa11b82bb06b33cb7eef0b65bf6ee3ee06d50ac8b789ecff7cb1927fa1c79d268ebc678cdc55bf6a9d1837507aca1d489a5aacdf413e8ba11";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/es-ES/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/es-ES/thunderbird-68.1.2.tar.bz2";
       locale = "es-ES";
       arch = "linux-i686";
-      sha512 = "b136302034d987594f65e68564eb1e6b1713d79be39e7b90f8ca73c74faba06d97afd60253ca34f15a415575c412be6ec1113598e86b0b7c4d8ddba35301cbe5";
+      sha512 = "f6aa59234e086c73b57ce40da7cdec2dcc048061535ae7c1f14d8794174c66b17737e9ba3b68f5097f77b57c8ad1137dd57788ac8e9c60b25c24a31560932278";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/et/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/et/thunderbird-68.1.2.tar.bz2";
       locale = "et";
       arch = "linux-i686";
-      sha512 = "5a344c70202d884827231d0a7ba06703c7a265fd3ad59f1442b7d4bdb57fed06b8d6aabff4a5d6193a7b62027e243cfd27cbcafcdc1ce97baa7e0f3317f64e49";
+      sha512 = "a6498675de177470b21336f24f367386b281cacdc4e30083cc6fc70327d23cd2a17297979423864fc259149b6172f6e9ac946cab7cd6f827c51ff08ff26a773f";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/eu/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/eu/thunderbird-68.1.2.tar.bz2";
       locale = "eu";
       arch = "linux-i686";
-      sha512 = "ae417ccef00a3c5a2fd33ca653d35575126d18cd991ae32e25bbcd8f6d8a85f282929c2f2c78ae0f12ccf85a418cbd9518f6d28f89d6bf38c41d3509801caf45";
+      sha512 = "96dae92d53f74fb6bf73e43b7f1bf8569f7c272b926d735784184e4f014ede6afc8c94f796388dc1718c4fa06a0a0e84ef68f04d266134e7703b7e82a6b7ab88";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/fi/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/fi/thunderbird-68.1.2.tar.bz2";
       locale = "fi";
       arch = "linux-i686";
-      sha512 = "2046eda267c49edb5bdf268265dd02f638670c8d6f1310fcc496c1acab2c777e39c5a974dedbb7bb1305f7a9ecf11c64303f8857aa7fba66f76a62cb89e45b23";
+      sha512 = "80c3c5a91c7cac8886592cbe94687849dfa1da7294ae52b737cdbb47ab791d5e2ebdc36fc54fd692ae7a75c6bd31f32fd68844706b0964347ca3852cb85976df";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/fr/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/fr/thunderbird-68.1.2.tar.bz2";
       locale = "fr";
       arch = "linux-i686";
-      sha512 = "f483c884064d13d11d4085a72c8805b5c10564f2926182c649c5422c31c8014a75948d2dbaa612f29b1f64b615e6e9bbdb2c4c1c406c8b57f13498ec1f29674d";
+      sha512 = "ce65b31727bc4554ac1633a38423443556247316ab63d68bc769ff23bd23a0b149b43c5099a0ce64f54cd61c254ca0a900fa8920810e2ac894b95d8f27462bb2";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/fy-NL/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/fy-NL/thunderbird-68.1.2.tar.bz2";
       locale = "fy-NL";
       arch = "linux-i686";
-      sha512 = "b8fc327bb911c25be29c8ae5a664a2b000ee08183388dea6b75f56105365f541a5f81f6d00089868ad20037809c2e4a33dfcc988567fbec187f41abf66d4d6d6";
+      sha512 = "4412033cb53ec54bc09af6d990f9fd77230d20b5f8e155a22af396e749f3232aa3c31e29290352183ca006f07e0f05796745e94ad83d14f6f3424499d443a03d";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/ga-IE/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/ga-IE/thunderbird-68.1.2.tar.bz2";
       locale = "ga-IE";
       arch = "linux-i686";
-      sha512 = "4c456ec8474109c7b136b14ba49ec8b155f6b7194ca4db618a3daa7affb7dab4b757a8536798cd59241425f4b2404a28f6f3d99969beeb9448192a8faf8fa324";
+      sha512 = "dfec6de33c96848028d7c80a6061a3449fda29627e1765e470ccf155fa514c8118961bd5d8d0f7498b2926d55b6da72ea0c4b441ec5601994fa3ccbf7609447c";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/gd/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/gd/thunderbird-68.1.2.tar.bz2";
       locale = "gd";
       arch = "linux-i686";
-      sha512 = "d126c7f9c29102392c8bf2643130f7cca7add29e60d540bdd344f54bc7535b10e70b224ff6adb0d1f8eebb86b933f1f232b768ce65cbb0cda68347dccd8fe373";
+      sha512 = "eb0e9c800c79b18f43f43a2cadfab876778f1f3a0cf8539381e729b6242f27847a2ee79fcfb32300f644488a1f4ce86cbc5c02799f27c72bcc0207eb21216861";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/gl/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/gl/thunderbird-68.1.2.tar.bz2";
       locale = "gl";
       arch = "linux-i686";
-      sha512 = "35c855e9d0df8030e455af1fc1c704ef12f598f598f15b2951b412f9147ad5f3dc129c7ce7b4d3757ab67773e9af75459bc4acc07fdd1390c0d080214840d903";
+      sha512 = "1655f617574ce50b98be78b7b8eb9f522f48db116b403cf3463cabf20b97c519587881f2a00d8d9d28524972fdc5f51586bf4cc91043476e4519c1a5550ff84e";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/he/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/he/thunderbird-68.1.2.tar.bz2";
       locale = "he";
       arch = "linux-i686";
-      sha512 = "361df030e5bd3e876865fe727e41885cc063f1091e0fb6ed71530aaf2cb88b8ed02c6d762939668cc2bd2fc7d861ef0e737dbd7c7ace9a859158c978f87fa6c3";
+      sha512 = "ce4426dc6795c7fdee8e092ee1cfa3aebac5963eedf4ed57ff3b1e59970556478bde89c3b5c838df0307d44c0df78a34961caf5614c326e146a77a4212448acc";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/hr/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/hr/thunderbird-68.1.2.tar.bz2";
       locale = "hr";
       arch = "linux-i686";
-      sha512 = "92bc3303a6a0bfde8c287e98593f3a88ed1b44257dd660cfc418beae15780c06919509c48498633ee85fff990ae447f71916bffbdbd1a5eb691fe8d880052c4c";
+      sha512 = "5932389b2faa966212d9b77d90f5e8a273b255b0d377a6f81ee15d1474f0577f1aad3f7a4e0fa95eec20f14a8d9b76e9c9fcda1f13a69d011aa755dae2a4a85c";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/hsb/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/hsb/thunderbird-68.1.2.tar.bz2";
       locale = "hsb";
       arch = "linux-i686";
-      sha512 = "6a18e62fe60fe7694fbe305a65a497987934af299c83ea0410b08fd139cb988640f511595340b4522fa64550616864060df7423bb0e23696a29dcf274c5987af";
+      sha512 = "57bad4b0f95f0b013320421d60ca44271c90d7f4f439b4a8840f91771c0dcdc195d178558060acf3785bed897b928cbc8ed37c79a8447e5f509c45fddda6dcc1";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/hu/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/hu/thunderbird-68.1.2.tar.bz2";
       locale = "hu";
       arch = "linux-i686";
-      sha512 = "f6a4e4844eb10964c95e0cd6a143128e970f40bda283d63ca542ad707c8818c47106e638fe2cd0e5c88420d31fcb7dd86888fa764ccf4d6de009841dd06bef65";
+      sha512 = "6de29ff54307550e3a2e5aa1ed70dc492702204e41025e09435f7cdf8a89a7d939ac735ccbdcacfe38672691370e6524c5d192bc8429fcdb9e81b5fe9df4d51a";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/hy-AM/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/hy-AM/thunderbird-68.1.2.tar.bz2";
       locale = "hy-AM";
       arch = "linux-i686";
-      sha512 = "1ab27605d214695d3db36d337ecd33853cad37b2355c5a5a89da995c3fe655f25f3a1f7e01a9903e5628061bd65d0fe43c49e93558939d152449a81cc91916fc";
+      sha512 = "6c920b74ebc8847dab58a67704848b09ee5e06dc22dc9f5c48954368da3e8ef7119d3ba0c7c5c2d52eca4b341fd7152d479d17eeeb95c626523093d6fbbbee58";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/id/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/id/thunderbird-68.1.2.tar.bz2";
       locale = "id";
       arch = "linux-i686";
-      sha512 = "330f0b9b8c854c37250679ce6e9cf3882153dec717b3b0e6a29524967c5e75c6c784547e9055aae232156c6e0aa0cf833060ea9e192746185c472b1289c662cf";
+      sha512 = "eaf6e5af40dd50105f97b2fe8f6174625aa143a4addd6dd0f1e64139ad01993c53e3c84b96457a26013a580efa2814f27d105fcf4dc4f2784ea70bf42570e438";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/is/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/is/thunderbird-68.1.2.tar.bz2";
       locale = "is";
       arch = "linux-i686";
-      sha512 = "e8856b72d2950238ea82095fe96fb93872ff6ca8da2ccc666386ce08700f7fc137fb3957ac75c90872b7db3b15095892a3bf39d4169d364c93b79abffcec0588";
+      sha512 = "84a1852ed718601d66758d0c08b247999b3c138e474844943ac72c80f268aa85c62562fd24e660f53e53dcb28d9a719e34ad77e39eb373e35ba0df40b1c19de4";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/it/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/it/thunderbird-68.1.2.tar.bz2";
       locale = "it";
       arch = "linux-i686";
-      sha512 = "75c7cbd7659f5b2156ee6ff05fad47f8c0e9e41461a79ec1f9c35bf15d696f9526789a6192e3dc32b36851d17958351f65f76be50ab70309fd8bfedfcf579e64";
+      sha512 = "9e2d9072f3379e4ef3431ebf55735d56057e340dde1e28dda67f34cdc7ec89441548f2372b14d1b9595574e9f4e8f43d03e93eadb565960ece64c4345624f6aa";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/ja/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/ja/thunderbird-68.1.2.tar.bz2";
       locale = "ja";
       arch = "linux-i686";
-      sha512 = "ad790fdab0bed7a4828e3654999e3c3b04dc51f04ba4ca12e60d9c70b44236e6902b0dfaa70842db661c5fefc28eb7f2045d78ff5df82224d7e0550dca516f95";
+      sha512 = "7d0b414cc208f3dc8cdd097b1512b1d044ec99981621154ed0a321c07354a5b0d8aebb4bca0a1e8662a8e808d62f68493ea396d700271a7ea1b39753172ec36b";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/ka/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/ka/thunderbird-68.1.2.tar.bz2";
       locale = "ka";
       arch = "linux-i686";
-      sha512 = "371fb961b63f170ab0521bd2fd590244966a8ce9935f5352baaa244922425ddd46f40fc6f8d5512fb7b61c12d01e8d050fe53e77bd7c69f7b6a9135bdeb81e3d";
+      sha512 = "075c5ceefea39c3e2a1d5e14180a9d8952806f7e079e26538b6f33b6803ea9272bf84cddc77253c74cb6d88a324326a2144aa888a2a83af142e232699fea23fe";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/kab/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/kab/thunderbird-68.1.2.tar.bz2";
       locale = "kab";
       arch = "linux-i686";
-      sha512 = "a1e6fa908913e56e17272545765092f3cb32d6f5807db7b7bf02d3eaceac37a76136cbfdf0c11e274c7a59b8a1db8d8b54ddea6bdda75d0b1e9f869eb62d8fbe";
+      sha512 = "06a4ee0b4e4d0dc4a85a7635f1542ab773ec8a44265e1afcfc62de0ac2aeb6d3b835c37b8f028f679085f685a8b3965aee66363d330fb50a6ca834c3e557c269";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/kk/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/kk/thunderbird-68.1.2.tar.bz2";
       locale = "kk";
       arch = "linux-i686";
-      sha512 = "2953c0e23c7153e96cde831a607e688540522698649bed526066bdd527ab8024e6007842ce8cc2f6681ab6de81250e63f52c3a0bd51f9ce1a495d19f2446b2e0";
+      sha512 = "ccafb02a5cc4f936bd7e7eee42ddcb0c055005b348bb41eb351f9866f1b58c184a2dd75ab77bb51d73d125f170ef33942a4086293c95690d0c20d6d1c32bfde1";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/ko/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/ko/thunderbird-68.1.2.tar.bz2";
       locale = "ko";
       arch = "linux-i686";
-      sha512 = "bbae4b68e771c5416285edf8bd5e8d9f117d5bb9b5da4b4d2d4a90e89dc74e0be32b53f123426bf356749dcb3077f3c28fff47037df2a4afde90d08899794e01";
+      sha512 = "100b761bf8d128584831451211ed8383ced7aca5b668b6f607dbc78116c073f0aef37c7e1a6fa3290e8e1c6b2f791fdb87f7c59e211561215563fc9809b98dbb";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/lt/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/lt/thunderbird-68.1.2.tar.bz2";
       locale = "lt";
       arch = "linux-i686";
-      sha512 = "a074abc38275119652bbd69765fa36d3865253f32ca7efaaf628aea94ba6316fb581d083eb0284eeba530bbbd8f2613ea43ef6cbec6090c377449e16a1cab272";
+      sha512 = "5cabffb1f411d3a0d7e2511c6b74d08b6d83a1ca29e5631ca9f9f45d7872e08334f2165597c39c0a78851959dd2556477628b349243ea4d34a042dbeac7591a6";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/ms/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/ms/thunderbird-68.1.2.tar.bz2";
       locale = "ms";
       arch = "linux-i686";
-      sha512 = "a956870831e313917eb15e836aa1c3b5f774afce7a1962f0041c07008b627d5dc12821c091e4777181a15de94d62df565caff10c620cf48d08db0fe2391ec8d8";
+      sha512 = "7440f55e8a3a3dde997ab6551dd1b71a7dd77d87e3a168a4fbdaa8af65ba007b1d10e81df39e7e6dafca68580e411e27da40747411ffd76409b09b4b0f9b37d1";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/nb-NO/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/nb-NO/thunderbird-68.1.2.tar.bz2";
       locale = "nb-NO";
       arch = "linux-i686";
-      sha512 = "425ba2a0e7401d83a4f98389e108eeb85ffafe685a748526012a47c07768278879d0a9795da0bfca5a955f607afdfb5243a4a5980d85d0f827d0253c5f84daa8";
+      sha512 = "2a906111d6911006a2f403f5072e3eed959125cd8987d6caef17de74351fafb7a86c2cf986781291b9a1827d54f86786f91d7a12ac7c66f0f1f7ee25df850196";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/nl/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/nl/thunderbird-68.1.2.tar.bz2";
       locale = "nl";
       arch = "linux-i686";
-      sha512 = "dd05524929e09c8459ea9bde675e645af56e516cfe087862d4b869401b54fea9766553de4edf340ae936d9db169861fe655b3e258cb2f824237de68ba087088e";
+      sha512 = "a93eee891ea89823d9a87aadaca380e8a2bf65473eabb442a8b1247db398da0c2cbf8f3dd671db1c649f6ca830fb69ef9b8ea91d5f1775f284a931665c5b2811";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/nn-NO/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/nn-NO/thunderbird-68.1.2.tar.bz2";
       locale = "nn-NO";
       arch = "linux-i686";
-      sha512 = "5d74324cdc78563e109f0dd151dd90133baa3d93ecd7c24e3ab8d0b36a402f524e97c58889a4d5ad2bbf5ca08d785b45c660099777b9706441bd7fe5b8c508d1";
+      sha512 = "55aae9b5115f4d3b88c54e676c7823b3fc1a26c551d25318fe3ebc9233a15fd46c78c5db03696eb32c1e7ff6a0d9b363c3010310848d0b1093cfbf0c7472d58a";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/pl/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/pl/thunderbird-68.1.2.tar.bz2";
       locale = "pl";
       arch = "linux-i686";
-      sha512 = "09521b3fb8f49631c318f6bd1e8bad27f9b75994c3b1e8b57014d9b290cf6cf338ea30ff46c6b07fb2dfd456fbca18cb609696341417bfb39740253be2a9f678";
+      sha512 = "ca8d4acfc5e5af8147d82d722ce7607261c25d29011fc4048263680342f76b1e11cb90bbc2ae90b8bcb57e0f3d020e7da46ed17a120c100f3f305501b8bb8045";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/pt-BR/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/pt-BR/thunderbird-68.1.2.tar.bz2";
       locale = "pt-BR";
       arch = "linux-i686";
-      sha512 = "9a5c096a5e2bf3d3446c0de33fb92995ca71e994e40fb5b66001f7afe5d0e196a7b3b0088b8e51fa8e079af42095c321ebf9acf367408d9c99c33ecdc90dd57b";
+      sha512 = "2e3a77d7a59cf00d53815a40db42cbb5ec815aff3c13a2ab1b3ad4ea06f9382fbb69e095e1b97681a59d38136ece0ee409ed2d53e6e5897a028335eec7b84ac0";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/pt-PT/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/pt-PT/thunderbird-68.1.2.tar.bz2";
       locale = "pt-PT";
       arch = "linux-i686";
-      sha512 = "c19d39ace2beb65123f09129545cdddd303726c2efce12b57f5919435cd6d432c592c5fe48f86ede44a949edf1a1a995b3094f26266baf18cabb79188b00ad58";
+      sha512 = "a6bd0ef364ffb596e31159fc7282976e2172b80a9adccef1cfe946e13a581a451ceb934dcd643b088b9543f9f5e14c775cabfbe5f8bdffd354d9fbc0eb1e184b";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/rm/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/rm/thunderbird-68.1.2.tar.bz2";
       locale = "rm";
       arch = "linux-i686";
-      sha512 = "839f4e56a788762578de09a74ce8974573b575eb0e0f641f36d2d6086eae08e2a0cb6a610f4ee2ce00db0b8f0549c9cdc3ea433ba3e0a1eb5f6a9093542b94d1";
+      sha512 = "060215a759aade6326d5a611f299d07a97694d78abc214ff0c67aa3a28b318b576d182c3726591e2f25a0791e8ffb148fac03d8e3e4081e853a1efd8911493d3";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/ro/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/ro/thunderbird-68.1.2.tar.bz2";
       locale = "ro";
       arch = "linux-i686";
-      sha512 = "0ae5d25b55971b41594676678dfeed2c5f0c89c3f4c8b2649ce2a1ae9183c1518a07410e46b9fa86d5f09f18f53f4a6c37ecf1e4e72d6414b065dbe3f46d0d6e";
+      sha512 = "c115a1ab01a1d5f0aa948e3b8295cca40c528e9bb14c052d72aaa79b541b48e64c7aa0c2fef0776bf2d154180d8854a4430836f6c1c70d67ae40004f159b6290";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/ru/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/ru/thunderbird-68.1.2.tar.bz2";
       locale = "ru";
       arch = "linux-i686";
-      sha512 = "fc00117c0caffb90ee70583692add1a0aadb8a03970c8cf501aeb248bf4abe1d8d8046c2c170b42248d0f1f11241067508e35aeb0db320579882905156827527";
+      sha512 = "ec521ad7178a89b569266977ba8bb5044915d8cbbb50138dfac8d3be61f95eacc4fcb069592f748f09159485ced11125453a1e33b075dd2a8cf5d6825d29145d";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/si/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/si/thunderbird-68.1.2.tar.bz2";
       locale = "si";
       arch = "linux-i686";
-      sha512 = "6345bfa3abf1ec899320696b10553f0a75b48f2f2dc317c5d6ac10ddaf09a7269353a73aec84ef4d7501d064e409d434054711441da3698f1ed5af653de4970f";
+      sha512 = "747321d61bd547ddcb65a95268b7895cec394dc2512cf462f010a5234ecd3317229120f8b387b55691ea8205db8a30f07f8161d8582d23640892aa3859cfc024";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/sk/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/sk/thunderbird-68.1.2.tar.bz2";
       locale = "sk";
       arch = "linux-i686";
-      sha512 = "745514c55e85f71cf07bda02a842c8452c454a80a10bfea20e9c5750f1702809b4c589a2c1d3127c599a91ac0fab458de8c4d66afc8511e64278f02638fff63c";
+      sha512 = "7119c9c84e2b412523bbae3380116dc96fc0e0b605b41bc548fd5adcff0368925f19a94f5168f1db539ce4ea85af1d36dc4b65076a6752f0b0afd80d57a2ddc6";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/sl/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/sl/thunderbird-68.1.2.tar.bz2";
       locale = "sl";
       arch = "linux-i686";
-      sha512 = "2449333ceec017fd3b6e3bf673c3aa553b9c52c07a09e02e773e42e2c6acec60573183d6a09c5c085ed9389c1d48c4f02acf50d83499421bedb3094823ddb34d";
+      sha512 = "c20c51648a2b9b5d7564732bd5054276886d712f74bcb9b1889af68c5945c7805cd75354f4f85b091f58c16418e88a13a9794fe98d5ef14400781b5edabcd340";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/sq/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/sq/thunderbird-68.1.2.tar.bz2";
       locale = "sq";
       arch = "linux-i686";
-      sha512 = "7a2ac8f6c04cbdbc222ea1218dcc64928b6d5038381a7655db34cd568717854197fe4b77645b2ea07b4b76a724c2e8196db693c5e367d09367edf1af471f358e";
+      sha512 = "4e96a220044cb0025e08fb2d148e43ed93784e9404efd14caf0fbedf3fed538cdabe8611b0cbdfe09f664d90d29d1141160fa61841a5ec859d7e1aa5e7c28e25";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/sr/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/sr/thunderbird-68.1.2.tar.bz2";
       locale = "sr";
       arch = "linux-i686";
-      sha512 = "06db22ff1ed32c1311d62d1cb860bb22686d5893985bf16fe2effaff864b4352788889d5e2f2ff6c450edd4be9d9c1f33ddcff513d5eb2cc3e88fe5e50c33485";
+      sha512 = "f2b095520b8f19dce7ef66702a111f02dd62c281e7ddf320745708d7cca140b2f625463e5b5e6a9ca4eee206933ab4b3a13738aa02b6b136bfa294322ffbdd08";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/sv-SE/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/sv-SE/thunderbird-68.1.2.tar.bz2";
       locale = "sv-SE";
       arch = "linux-i686";
-      sha512 = "f1a43a44dc155a01cda07041f554eb3474c35621ee8d8c7596aeee2746da12aa934d94f436014218a360b7848888d0e49285ca66cca8209b7b02d044c29571f4";
+      sha512 = "51e8b1768cdd9d27a780a3693e10fee223723507d8c2a8f3b97f31c43000107d9fcde0cdb151ad3d55bbfc84e6c5805c40aaf06f1b41f33a72b537ae106be86e";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/tr/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/tr/thunderbird-68.1.2.tar.bz2";
       locale = "tr";
       arch = "linux-i686";
-      sha512 = "e430c26852fd2cc3b9afabe9f8c3e1480e3454614bd90c766dce2b2cf652fe526146f79bdc0e25a1ce4979c1e22c0af90540659df5fdae89b0498428a61e0d1b";
+      sha512 = "92cd47d7e94e7b9bd5e165eb16600c79cf0f4062687a2ba53d6a3db8314a93001f40ad86ddbc81f6bd9006b7229bc9802a011c7b44206c0e1a27b3d4d65b5bff";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/uk/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/uk/thunderbird-68.1.2.tar.bz2";
       locale = "uk";
       arch = "linux-i686";
-      sha512 = "d6717aee4e1367ba031d03a90fc46ef397f9bbe6ef1d2a5537df77dca1d042e83c6fb44baef9ab01dc47de0f481742186220542831bfb6670c7a756a77eddfad";
+      sha512 = "396482e2aed870bcc7a2fb68c50db99abb8a08f419068a2211ae50be1acc7f89d8dfb686c5b73abdbe3bb14ab313ee207460d68dfba6ae8c6254800fffc782d3";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/uz/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/uz/thunderbird-68.1.2.tar.bz2";
       locale = "uz";
       arch = "linux-i686";
-      sha512 = "58ba68d642eeb1700c6d0994260bb16028fd15b49697c6e99e61e73d90275e0e4d2e6957c2af60122ca7be8804c1ddeb15dc38090287335a674104da3cd1cb47";
+      sha512 = "1194621d0a3db67b47b59ed118986dcae9f1b1032ef37ccf99ca7ed0c6cdd10ae073c846d14a3f277321cb9fd96f5e15b64dd0dcf1675dbc56b568efb762324f";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/vi/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/vi/thunderbird-68.1.2.tar.bz2";
       locale = "vi";
       arch = "linux-i686";
-      sha512 = "9968cf02fe2b58f21e228b9292b48fcf9df5beb805335e7c77332231690b2bfcea29a4abfe9e834a85c2e4f79fe55df4590a2ec17676712c1b30736f48704bf8";
+      sha512 = "832d9bc4ec6f77f83c9633dcb6bbab3134e2dbfd90f53b4602efd954d1c569f3101a947ce642f1539c4eb7099745daf7c28e5ab87eefe64cd9a4a998ef992a39";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/zh-CN/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/zh-CN/thunderbird-68.1.2.tar.bz2";
       locale = "zh-CN";
       arch = "linux-i686";
-      sha512 = "41369b102e82285050147d0e883fc20c6b7d311a1a8cef2efd31480a6eeee8c3ea5e0a9e9968c3d903d1fd92aeec331ade3cbcedd16cb254a74c6049ec0ab410";
+      sha512 = "50f088eb17003263c014231f3e61b6bdc208665a10add3b0fc272c8632addd6154d1c16add2b9ae859cbb2f627f0dedd0cd84b7f4f079c7d510f6a2d8df51895";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.1/linux-i686/zh-TW/thunderbird-68.1.1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/68.1.2/linux-i686/zh-TW/thunderbird-68.1.2.tar.bz2";
       locale = "zh-TW";
       arch = "linux-i686";
-      sha512 = "37e07f78c2ab67d040d6cd4a511fb3e6a641ca00dd659b51d5d320e79251bb2096dd6719da819c22306e10af9fc88389212129d20064ce110d06d49bf01545b5";
+      sha512 = "41bff47e9259f9e91035376e6e05e3c6f9bb538802aef8e082111adf49bfa09c2cdd883ead5e3f2aa2edb109c9ba162544a19bcdf1da40eac2691ccef43cb811";
     }
     ];
 }
