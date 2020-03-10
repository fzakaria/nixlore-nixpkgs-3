From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] firefox-devedition-bin: 73.0b1 -> 75.0b1
Date: Tue, 10 Mar 2020 20:48:40 +0000
Message-ID: <82280.patch.8a103707031b@nixpkgs.nixlore.dev>
In-Reply-To: <82280@nixpkgs.nixlore.dev>
References: <82280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82280/commits/8a103707031bfdf0b2ddcf9d0cb52dbba1f05caa
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../firefox-bin/devedition_sources.nix        | 770 +++++++++---------
 1 file changed, 385 insertions(+), 385 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox-bin/devedition_sources.nix b/pkgs/applications/networking/browsers/firefox-bin/devedition_sources.nix
index b8fe9cb72616..1fffc6f05e8f 100644
--- a/pkgs/applications/networking/browsers/firefox-bin/devedition_sources.nix
+++ b/pkgs/applications/networking/browsers/firefox-bin/devedition_sources.nix
@@ -1,965 +1,965 @@
 {
-  version = "73.0b1";
+  version = "75.0b1";
   sources = [
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/ach/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/ach/firefox-75.0b1.tar.bz2";
       locale = "ach";
       arch = "linux-x86_64";
-      sha512 = "850d709f8372ee7405ded82f8e03a81e5e36d6aea40ef9e60774d9a60b2bd6885a37c30dbddaf00db3a3831eb2013b63b1f010e9f4bb04309f339b0963ecf62f";
+      sha512 = "433a27c66e1f77aa14de3f1f74c81e727e9d511a3b99800fc90e08c1ceaf566dc980ee48121aeaebfa8912a9ddccd623fc8be38611923b86f6d8c62734c0325e";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/af/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/af/firefox-75.0b1.tar.bz2";
       locale = "af";
       arch = "linux-x86_64";
-      sha512 = "8e204e927d99499a5849ecf0b4b6c0293aaa7d4cc3af2be5eb63ac4c06e543a1a298f4b2ded4350b545c36d9fbf45333e9bc9581754c52fe639d5e8ad1d15ab5";
+      sha512 = "c0f6c1549b9fcd3629c3e4538e94913f1b79a168c97d0f60b6cf4b5e2ce963f60bbcfbe110615e32435f33a1990a5551b45ddb810429cab1688666ab0777be48";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/an/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/an/firefox-75.0b1.tar.bz2";
       locale = "an";
       arch = "linux-x86_64";
-      sha512 = "f70ec6fa8bd7957ec54c693783fc9f0ca2951e2d256f9aac6271c18191755cab0675f9a7ff937de0275ae9f03687534fa7ce4176966d93ccbd8620ee2ce9f2c8";
+      sha512 = "72931acbd742f60a776267e8a5ca1ea564abdaf3e7dcbfffaf35ad5874f2c6426555fd66a066e42c6ab9ef3ddb0bfc8e40dad01f7138c5954cbf920b2628f75c";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/ar/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/ar/firefox-75.0b1.tar.bz2";
       locale = "ar";
       arch = "linux-x86_64";
-      sha512 = "2621a62c164481e2bb496b1114e12024e63b66ced800acf0a81a4eca4c9711b9d3802d604c5d5095c7140e32db06f6f04589a4772bcd0bf9b17b2bb5927b41d0";
+      sha512 = "218c91525952ebafc42904c40457261af4cb9e3dd12cb7f2e5af0cbd4c89164435ef6514f4b51c40f10e9b44444f3cfb69e711bf89f32a20736463aab61c78c7";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/ast/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/ast/firefox-75.0b1.tar.bz2";
       locale = "ast";
       arch = "linux-x86_64";
-      sha512 = "14a0a71e6fd67cd6c448abfe6d7e6eb2185652a60e4021d1dac355903b359e6c457cb1a31bc8b3ac32f0c7c14657fdbd38e0aa57b5ea361f5c66c723aa5541a5";
+      sha512 = "6cb54e156e6450ca5e4e2addaef039af1f52dc0f17e5caa47cdc373e0f5f01138d90dbedd6ce80a57bb17e02af62bb5111e94e5dbd7527e31eeafadc7776ab9b";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/az/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/az/firefox-75.0b1.tar.bz2";
       locale = "az";
       arch = "linux-x86_64";
-      sha512 = "a335cc792fe1e30837f13da0c07f15ddea504260830a3b35b24cfc7ec3bc5700dd9f9e47f20d198864d6b3c8328dbf8a5e32ac7ad4c201fe2a9b703e4b739ab9";
+      sha512 = "f06af2d892484e9bc3c50d44362da4d9f384a8f577731254bc4750255a400959cfd8805f8e1a127412b9f34340d07727204bbe7dbad9cfa88fe00db0bb4b1353";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/be/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/be/firefox-75.0b1.tar.bz2";
       locale = "be";
       arch = "linux-x86_64";
-      sha512 = "8c60f001dc4ed9714bdf66dddd755607d3db99b919b552c6566197cf8ac010a6e6f1f522a267436ea7bc4f7d860b04b89c7145a46d6493e5e86d5e3952f721e9";
+      sha512 = "5ecd272941757b810ca412a2e05a07e4521f5d307d14c9e02ba50d9607625299264bbb37999670d9836d21aadfbf1251f8b2592f360844aa2ddabe9657934ebd";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/bg/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/bg/firefox-75.0b1.tar.bz2";
       locale = "bg";
       arch = "linux-x86_64";
-      sha512 = "5c124d5566a3d8556712f0515624281b49e52fdbd171b3287a67a0dad4aab024bde2fd29559f9f97c8f0e6de9b8fd3ad5bd6443323da3cb1ce56efaa718ef3fc";
+      sha512 = "a8c8bdf97b68ac8e6bf395b92066cfab4c739af3ad309a5a7ee9d751efd94943e29cf23d8fb67388d09de70b902bbc2efe8e6852ded087a2cba2fcbe46c93924";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/bn/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/bn/firefox-75.0b1.tar.bz2";
       locale = "bn";
       arch = "linux-x86_64";
-      sha512 = "6e714a7bec26060f73c7485fb5cf21483fc4c6046345a3193489664a2b63063aa02c87819cb59369d4170db1b30cfc3bed86121cc698db543b8f15b7780c4c77";
+      sha512 = "c92b7b74a8cb2196b03ded3a7e1f784ef3457d1934ff4a930b014cbfbf4432d7d1e7a912e9f9a79fefd3ce5e29bddb57a538bcfbc3e37c5e9d1c0c02df0070c5";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/br/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/br/firefox-75.0b1.tar.bz2";
       locale = "br";
       arch = "linux-x86_64";
-      sha512 = "e814c4565cce633879f5ae38f2335171581b0dfb0d92e8e353d8b9958fbf1f858a0568c17c5ae404e65d1050d70e7176ffaf492772d9aa6651a4ab1746898e28";
+      sha512 = "92ee99fcc5b2f52d1cdde4967860c987f18e8fe0b2ed88b305b309ae18063fb4e8d74af4ce80760607e6181cc12c9756627aa8c1df1d39c67abd19697e191901";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/bs/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/bs/firefox-75.0b1.tar.bz2";
       locale = "bs";
       arch = "linux-x86_64";
-      sha512 = "a2f3e08fa37a8cf25c121f479e044387bdae358f3539d4eefcbe29111f0b3a0f5fb19a37a61e5c94f33f29034a00fb7343b7cdb5721c3ba53ba336913b054078";
+      sha512 = "620d332e5e56b7279d5abfe2f74946af984dcb85b47bb9670e8ec32d932023601ceb5246309c338f6eb5281d2f37cbeb75206c9e9174332b32b4037e98c0a4d3";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/ca-valencia/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/ca-valencia/firefox-75.0b1.tar.bz2";
       locale = "ca-valencia";
       arch = "linux-x86_64";
-      sha512 = "b873cb56b96c3876157386748d012d009c58be8248602a8f20c96cda848318d1745a9b67751bd4c7a858a738a2e416905eb67b4b858212ef89536cbb4844a17e";
+      sha512 = "bcee6441eba1980cc1b6c4f179f07bf2d439384b1183492dee77110b1982bc3ec224f654ff89f31dc06fe7fa6c292ace99b1a7f1927bfccbe3b9c63c36bb6c1c";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/ca/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/ca/firefox-75.0b1.tar.bz2";
       locale = "ca";
       arch = "linux-x86_64";
-      sha512 = "dc96f1a8e718f6b0a12bb273ac6f2ca9e20c0c7ce7e7de1c9c02fad16be27bac277f0528f056de4461cf1e3bb8566c5beb08402dfcb05f4cb19b3f7ca12d43fc";
+      sha512 = "2929f158e888d02e184049e1f5d7685ed1476f761c0b769efb61a705c203e1eaab502ad6fd5578405ef35a7cee633571f231d219b85c948e2d8e2b089c168548";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/cak/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/cak/firefox-75.0b1.tar.bz2";
       locale = "cak";
       arch = "linux-x86_64";
-      sha512 = "06a66a91e16d9620ad79c3f90360d7bc981717e2f6f5eccbb0442962344a2dd5806b96b91227804f7f9671e39400fe2de708fe0da93b63630f5dc6022bf1f4a2";
+      sha512 = "9abc0528ea23edb8fcec5e3713dd692eb16c0097f1d6c88558a9959ca1f33abf5e5184f8f8434fe912d04d5a3ac06d795cf8cd9dc91a250a127de3240fd7ed74";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/cs/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/cs/firefox-75.0b1.tar.bz2";
       locale = "cs";
       arch = "linux-x86_64";
-      sha512 = "4a7a30d7c59dda14db8c8559e4616947000a2d85889afb25e86c07d18db1dac9fc35f5c2f08827c33d8538fd44dba6d8b6b9c4d33c28a98c99f2c34404f4007d";
+      sha512 = "b8e0e76ea2a283ae480da8fe48163db94ff97bc8797f58b91fee7d6fb4366e9faf1c0e7a9df8cc8b8ce8cc298a8c90571a10eeff32b3af2c9367dc3f169c33dc";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/cy/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/cy/firefox-75.0b1.tar.bz2";
       locale = "cy";
       arch = "linux-x86_64";
-      sha512 = "bffaa315a4726d9483faa7a6898a7be52aca8257bca54d028c5ff33bd17467865bbc44c321ede77233f74972444887c220d526becbf32f55d6615de2cc39abf7";
+      sha512 = "e52364b44d851fc76434fb9a2d715b797896552ce6c6df869a3ae1f17decf721867b573c5afb7ddcf6919c35f41cbc2860997d8eb932a96182406dde45cca565";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/da/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/da/firefox-75.0b1.tar.bz2";
       locale = "da";
       arch = "linux-x86_64";
-      sha512 = "2e74bd31c76ad4c33323ca385c8dc9800f2aa68f633162f29c52e27cea88556d69dedddbee3710fd9feb4f9ebc42eaf207cf0a1a147c8ebfb98c6b33406624ba";
+      sha512 = "bdefaa59b4108c715a96fc66622be4387f6a0e0bba264ab45637604c960c4f31d83b8be16127fc090b9a63c4d3088e873f7a8c867e0a1aa41a6d8c61a951f90e";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/de/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/de/firefox-75.0b1.tar.bz2";
       locale = "de";
       arch = "linux-x86_64";
-      sha512 = "9bb0e40b6958280e8ca3b5c6c41b61195c67d2445988d2ae7bbaf8683965ecbeb4b3d28817a5306072f49db5501fa1f3199998a63e51b7b350ba7b07a2068dd4";
+      sha512 = "ba591a545c250670bea827757399b205f6ae1cd901f5f5bcb1ce415694b883b77498159174284bda7c235ec6a4f30d3a1f4d3a02b48022a0fd046919f8b921d4";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/dsb/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/dsb/firefox-75.0b1.tar.bz2";
       locale = "dsb";
       arch = "linux-x86_64";
-      sha512 = "cd2722b4bde66e7976abae7a17907906f61df2ddc73173c0b84c0f94a96f03ab726ae4c083c996321d943de41c2cf1872dfb2523161b8c020a36b8a34453bb66";
+      sha512 = "b10e918bcdc6e07edead223f4b3abd503284baa5c95cc5626e8fcf237753b72da73444532f7602c771f707552ecf1743c32ef00245dce6064791eaeddfaac71f";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/el/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/el/firefox-75.0b1.tar.bz2";
       locale = "el";
       arch = "linux-x86_64";
-      sha512 = "1802c92dd075a7c403c8f81ec420542af3424222744ceecb8ffa1317a8b72dd48e258cf591249faf5fed496478d2187590c6a98284e79fe69e3e5d5f1202cbb3";
+      sha512 = "e86e53f9fd78858487ac8bf4f8cab73cf18d63981c93116a04a067d1952f0edd155b1f1c63b7a72338b05a21965c360a32cabcce78f26ac6011f782acb0ae8b0";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/en-CA/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/en-CA/firefox-75.0b1.tar.bz2";
       locale = "en-CA";
       arch = "linux-x86_64";
-      sha512 = "f1894becb375402bb09b9e98eacff0dbadbf20c94e0f53a2302babad5c8f207965113f4f06a2076d71fd172390b1cefa6fd3edf2212f64d6a4562d5416d48395";
+      sha512 = "471e4ce7cdef3cca25fc6aa4b272f706bec0c6f93b8c3c115931396f257f288248ee54a70824eaa00e3831f28c4e26d05b009b91cb1efd6685e02cbc8db6bb90";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/en-GB/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/en-GB/firefox-75.0b1.tar.bz2";
       locale = "en-GB";
       arch = "linux-x86_64";
-      sha512 = "fbcfffe8af200b972f25e1d163eb53d2873deef4fe7339c84b3ab4888748690109bfa6a876999b3ec521d9aef57da1793abc4d1e87eb6315c868f857bdb29a9e";
+      sha512 = "e49e011a0605cd31cdcf6374c600dcc38ef3b381f1889cbeaddd9ea7ed486df9ed9ebac8652e1f8a39215a6c28f697dd4b9cf40d4a3aa09697d565021e0b84e5";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/en-US/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/en-US/firefox-75.0b1.tar.bz2";
       locale = "en-US";
       arch = "linux-x86_64";
-      sha512 = "7f140412066931966d4430d5675ea58c41261bcb9dd148ef40c050755ae31c571724a0636c4445d8ce1f2e42df7edbb464ea35e39ef23705314c73e0e00d2d9f";
+      sha512 = "1199b500a2efa9c3e4e7738a3ab65f99692ed9c7398ccdeeb1777165e4686fe0eeae0009c6f308bc701b815fb4c20f7409fb87fe8ead8e5c5e09af8a2fa4997d";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/eo/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/eo/firefox-75.0b1.tar.bz2";
       locale = "eo";
       arch = "linux-x86_64";
-      sha512 = "fc2c3c9739d272c169426df5bdf07593dbe9cb891cd60f1c52c6a46ad68d133325f2ef2af108f1b7cfa92382550257c4d5f924047ac420e24c09733c97110fa3";
+      sha512 = "e01b3a6edd8ee27383e98f458348ebef77faeff122ac3cd624052d2633e6c2166ff67d37a3ff15ab0b8b90928ea27f9ec1d0af728e5faaa4a035660412f2d7cf";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/es-AR/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/es-AR/firefox-75.0b1.tar.bz2";
       locale = "es-AR";
       arch = "linux-x86_64";
-      sha512 = "d777f934470f577c5e6ba87606e0f37f9f489ea5fb28cb8276dc65555747e7ea4bfffacd1bb5eb92d74c074618de883daf14c4719ec44a2c7e0f29400249cc9d";
+      sha512 = "de3c2496dd7ae1c92c1f64dbfaa5db31a4003a92f0e448fb5ef9ebff308512af7088897593b668fb2cd753f91ae606be8cb28b15b54e72245eb319c374809570";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/es-CL/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/es-CL/firefox-75.0b1.tar.bz2";
       locale = "es-CL";
       arch = "linux-x86_64";
-      sha512 = "55237f2c42b75668901c4723182ef7829c7187c1a300e939b51ffdf91912a4d27aaea951bf00ee2b028016644edf98e9546f4118ec0ee8c9ad2649dc55b738e2";
+      sha512 = "d33f7515f3addd332cc41b671f06c330402c5244f72ab894373d2c713a51cfee668add6069817008d84f62d0e47515c8fe5276c5c2c3dc53a0d7b1ee092a6cec";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/es-ES/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/es-ES/firefox-75.0b1.tar.bz2";
       locale = "es-ES";
       arch = "linux-x86_64";
-      sha512 = "1efd4f156151a61a1f65214a6f58dd38472a1759aaab1475333e29dbb136963f6422551f0851ad59c6f9e81a8c5c488cabd439e96bc04417241030b1204a25ca";
+      sha512 = "a3bb71a32bc411ad2ef002a4060b28e019b243f53a44fa8a0421383bb1bd7db63643aa2417b0ec9b64e3dffecb4c5f2b9b10c5f5f52ec48c91c773560cef6d93";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/es-MX/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/es-MX/firefox-75.0b1.tar.bz2";
       locale = "es-MX";
       arch = "linux-x86_64";
-      sha512 = "1f057d154cb3ee085990e05680be527efa56b1cb8d78ce97214f80c8d478776f77e0f44ee6825ac92d9bd7de3420c6445e0ba4493a1c173fec24fe56bf4518ab";
+      sha512 = "9b23993966c6c6f835be4980594b5aa4722e2df1bd3b9a7e1d3584b056887cdfa8802691cc7d3730a1a3aa6ff49a553ea5c113ae07f6366f3c8f1b210bfe6a07";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/et/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/et/firefox-75.0b1.tar.bz2";
       locale = "et";
       arch = "linux-x86_64";
-      sha512 = "7058df0d092f2eb5422b194303d511d65bdd24d56ff36707ca8a3da1dc54948a8f780f347caf56ad91a4557f18d28101f596b1f5e57bbee399a67a5b575821b5";
+      sha512 = "854d21e92235c907410c909dd858d9baff8fc4fcd68e0521cc5bbd5fd9ec0de99d3298f248ab7eb5bf48b54c2ba322f8d7884d97a813d16d98f84a7772b2d1b8";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/eu/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/eu/firefox-75.0b1.tar.bz2";
       locale = "eu";
       arch = "linux-x86_64";
-      sha512 = "e7c97e6360e2af7a66ef2821f9e309402a33355ec2675839cca5fa9516da2beb78225df88d9874df73cc74aa82bad4ce77702bd0f970cf2f015376665077e221";
+      sha512 = "a29ad7b8bb7203a6745f84e28d62f0cd49dba1da19ce9f7ed5331967017f23dd1c9de1fb18e2542a25c36c649fd87053c7e1f7ac49c0a13612565777c0f8dc0d";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/fa/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/fa/firefox-75.0b1.tar.bz2";
       locale = "fa";
       arch = "linux-x86_64";
-      sha512 = "cf7f4662845eeb1d028115bdfba55344b0a2c87ac1f11a78a9400944da9fe352236eeb4d05d87a0b017d5332d1bc3a37b425172e37df8e0ebfe73879ea3891b3";
+      sha512 = "fd82f228009d5fd6351ccce9f6d0089b50c4ff4a0149fe6404b3fdcdd75e45e10ce57895aab3901c624602dc392772b8002d04b82097f08a77895928b55dd339";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/ff/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/ff/firefox-75.0b1.tar.bz2";
       locale = "ff";
       arch = "linux-x86_64";
-      sha512 = "dcafabaeb5ae54e83488864b172b1b33f1b0fa555dcb33a42af0333317d839ab9facbe970a9337d9d0c56d66cd039715fecfe5986aaf8be9ebfcc0ed225b7b77";
+      sha512 = "1221174b3231df77dbc5ba834d23552a57355a507a2e7fe67ef709b78884ace18940346f36b3935414f47a973b628126e1885d1d22f05e6e82c949a18bef158b";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/fi/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/fi/firefox-75.0b1.tar.bz2";
       locale = "fi";
       arch = "linux-x86_64";
-      sha512 = "3a76e414d074a039244acc2b702c6994c4b298262a58b58da1cbc86dfec7e6a602dec425d6aa545d4bd223356520696835189f4dd90f4de11c453e16ccfedbec";
+      sha512 = "2ab680da75d4994184c12cec27390dca7a170fd1601d0d124ff80d80d93b5bb02222e3b06fba37e1500b7c6a54b54d3c39082e4817319fb5d909651f1db81e9c";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/fr/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/fr/firefox-75.0b1.tar.bz2";
       locale = "fr";
       arch = "linux-x86_64";
-      sha512 = "e04922de14b55e713b95efffeb0e266b2f4eeb7b8a178b4a312357ce3058e22d134723a49bcfca775a21031dee0bbe8d79ab2f088a2947350bb674b73bbe8891";
+      sha512 = "3741f788cddd2b105b3c842ae59b2812edb3d63ec52d92207a903ac3fd60a445c205d8338b48224045e24debe8ff178ab688812a8b7180542d89ffb3727065e1";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/fy-NL/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/fy-NL/firefox-75.0b1.tar.bz2";
       locale = "fy-NL";
       arch = "linux-x86_64";
-      sha512 = "a0d4475a7a81a051704c94053942bfb205f042b45fe0ee5ab54e452605a057ee0ce473f9a38ca61e361c75a71b09302de102b6e0001331616f968c8cdc400303";
+      sha512 = "48a554c3f13532bc17cca774a22d6beb910759d6d55e54abf9a5785bb35211a0af84ef8b590d5fc9f5f25b5020b2b5bcfd635d500394181bb5693c7d6688db06";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/ga-IE/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/ga-IE/firefox-75.0b1.tar.bz2";
       locale = "ga-IE";
       arch = "linux-x86_64";
-      sha512 = "cc59df2cc11f5c0612dcba54039acf23e691e80553674e61aed46facb3e347225bd6b0324381443282969df3042c26acc9565962fda3bb40edf878d3c5339b53";
+      sha512 = "073c58669719327d7277ec4c3336fa9e0d845cdb23321e3ba2ab904e686657a9639b6cbc1a9e80ad7c84b0384c7af31c41a692b78336f849cdde1e91a5677294";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/gd/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/gd/firefox-75.0b1.tar.bz2";
       locale = "gd";
       arch = "linux-x86_64";
-      sha512 = "b16353d4944fe2d495a3c15c4c4f93c95fb08d7c79f0bf073c6521ab482f1de075f8ef50b2c3e4677e0727ee280bc6a365782a6f8de7edcb56f27d3c7d9dd779";
+      sha512 = "7f248a42d3abc93ef25189d094caa8fd5ce52da3c3a574886cb85e540969ccc708f7832ee21d94254567bfd6e74073fbc85dfe07e2d550cb52a4c1857b928384";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/gl/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/gl/firefox-75.0b1.tar.bz2";
       locale = "gl";
       arch = "linux-x86_64";
-      sha512 = "fa031ee22557843ac794d5c8fa7095d89f01c5beb62821a0956e0c2cabd9e0b5d1a4323c5ddf9d5b9a169e6de93a8b731b2f274b0ccc0852834804e36516a771";
+      sha512 = "c3dc72e8399169599253fd61d4a5d59a4a6c4046f7df79ce7ee61efdf5008cfb6bb2b4013f7009cb9bc99c4fd666d8048156c5260d69c3a9422a81f56e91d98a";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/gn/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/gn/firefox-75.0b1.tar.bz2";
       locale = "gn";
       arch = "linux-x86_64";
-      sha512 = "aaa3f0a58bd1e30f52642e7025dbe271165572180a99f2fe847f95b3216765d4395d348ab7a31a957d77aa0bf03cc01614738c5e307ba69595edcb2549b59498";
+      sha512 = "ea73e3608eb5346cdc2fcca62ffb0a1f37840257c1fcbf41d2f6f0566384ef2034da7792007a4539e820cc99cde3320b89dfaaef02a05bb20fe0f0103ffcfe8f";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/gu-IN/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/gu-IN/firefox-75.0b1.tar.bz2";
       locale = "gu-IN";
       arch = "linux-x86_64";
-      sha512 = "60e58f15598b04b6573108be8188432173a0976d6c5a825ef4589c4d77bf8c5ff1a8b95dd36fb5006d91100b9ca2362aa7765f4a775cbea83f425918cc08589e";
+      sha512 = "36f86154048ab6170407ba042e9c5dc808d974255a0f45e423f829ac9cf7f00ad745246e7ada1984d05a4af03af2b699b5a1dc796fa813eeb1031038667316ec";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/he/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/he/firefox-75.0b1.tar.bz2";
       locale = "he";
       arch = "linux-x86_64";
-      sha512 = "4436e6ec5dd5a53b6b6961d82e82a9aba9822b1fe894c42646c6b55a230b03f8cdecd5ebaa017eb28ca748cf097df132b83877a2b96f8f4f365fdc5752e8f35d";
+      sha512 = "74e49874b9274f80e0f1adba4e4983a793b58d9d31551e2fe057ac6a55ec82ced7c739168567fcade2fcec582e50b5890b76473a11d927b53a8b0e1637a8aae5";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/hi-IN/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/hi-IN/firefox-75.0b1.tar.bz2";
       locale = "hi-IN";
       arch = "linux-x86_64";
-      sha512 = "7b7d1b7e69363c4111be2183a73eb576abe4b8186b8b5b75d9267a5dbe93b79a1bc061652131431fdf7cb91a709985b76879ee748619be8bd6840c52d47508b1";
+      sha512 = "514947852ddeb484fe3d558096f79fffb9de0dc3c39c1c1004258bb6db0a6b0b1eac90d0188fb93511d76eb4691657c9fd69c61cab72b446b5f731247fba22ee";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/hr/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/hr/firefox-75.0b1.tar.bz2";
       locale = "hr";
       arch = "linux-x86_64";
-      sha512 = "3ffa8bbfd2bd49bcd519b218041c2eedfd7bb65c179194d36b6ad3ead8fe44b53b5a5b77992e164df127e7e705d0237c0dbc3da9a7f32f35809669fcaa57095e";
+      sha512 = "437e2c8888046ec0d2d56de03b77b1d953aba43a0770103cd467f3eeaf7f52a496cd674d818aa758f68460552555e32e0b4203d75ff42363c93e4e203f35fcd9";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/hsb/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/hsb/firefox-75.0b1.tar.bz2";
       locale = "hsb";
       arch = "linux-x86_64";
-      sha512 = "213fbde96f739dedd4a865e6774f7af4308898ca668ab0499ccd29c2d0cfeef521da012950d9b5707ab77039ce5936dcecf2bd24e8f880522117aefd990be28a";
+      sha512 = "54a85fda720c87b8b0174b07da17bb3488c5a39163fe548cf766526d1c11775cf2c6e4b1c9a0160722f4e823ca3109a926a1be9124812fb5cf52da7ae5dd5aa8";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/hu/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/hu/firefox-75.0b1.tar.bz2";
       locale = "hu";
       arch = "linux-x86_64";
-      sha512 = "38c833563dc5d5a8cae209758af3d98829bd3d6ee0e29df705eeb2aa287eaf1ddee37dd3be4e926bef233d01032f04f01bfcf2fa81f117abd7e45d76496cded0";
+      sha512 = "5fda2081d77a5e072d3eae2acecd456f77814587de6af83109ecf048a739efccb8065583b89c2238f6a742b1331dced180571ab9b31f07c2748ddffe008b96c3";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/hy-AM/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/hy-AM/firefox-75.0b1.tar.bz2";
       locale = "hy-AM";
       arch = "linux-x86_64";
-      sha512 = "db1a992acf678d1cb81ad5fb3b190a22370fa5ccbc2ab853f2ddeca0931e25488efd415c747501fc8089e937ec445818c2118d412e4628388f1d4262ea968215";
+      sha512 = "98a891bb633694d64a110c96c3e01bb197223daecfad6d0a30974bbd04266eb19f445877798bb9ab0844e4e78647bca1e6d5f52c6752c484ad7fda85c1a9c5fd";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/ia/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/ia/firefox-75.0b1.tar.bz2";
       locale = "ia";
       arch = "linux-x86_64";
-      sha512 = "8f486a0aa74116235805f716b0387cc473769188b6adba8a1de1edce1121cc0345d5da9eb4cb83502fd926e8c4af583c29ea918c4316b434409f570c67bf8261";
+      sha512 = "eb775b74750a0ba8339c7ac797441804a67e5cafbdcd5115eb68090187632577f49b9a2f414044a33908d2323c61642da077772866d028395481d1157efd653b";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/id/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/id/firefox-75.0b1.tar.bz2";
       locale = "id";
       arch = "linux-x86_64";
-      sha512 = "7db992f94e3dbfef2fd855edd683b6a4fac9f5ae744df3c1d45ad8dd209c29b0c9431a36f30c8f1bab0223a0179587da2b3e4e86bc1cd2ea0ae61ef11df3c256";
+      sha512 = "882563f68514ec7c57c1a2c9b24cab5911642c2d1cac9f882046221682e84a5b590772f3e6b3ab0bb89961b4446982b9bff1031b8fefccd98cfbc95a00122121";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/is/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/is/firefox-75.0b1.tar.bz2";
       locale = "is";
       arch = "linux-x86_64";
-      sha512 = "1d4ca740d4df4dc756dc34d514b7ddcb5f4852cc65fe579d424b26b158f8abbf7b500ed06337a953a6a1d715c22542f9623caea242e647902821895d1a197dfb";
+      sha512 = "88604f41f85162b603de8b313770441a0a4184d22affd38338b7b16d5db57f55c04306e697c7ce43067e1c39e5cfdc18ff5e5aa737300e7276e31b117fe7674c";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/it/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/it/firefox-75.0b1.tar.bz2";
       locale = "it";
       arch = "linux-x86_64";
-      sha512 = "1f856ea042e578c0a540e2f2e68c0ec9c34655de48f3e6e8e584c4cfc5b0a19cc1fb2c698457c4ccb267f37577e69327a19be196e764960074736fda3caff2f4";
+      sha512 = "c0bc77546bb93b4795f2ed5defec39e269e690d1fa8aa9f9ff9f7f1841757cf9636d64a8f18beccdfcc084256921ad9c88ff2eab3d177f5dce52bd28dcd7e616";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/ja/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/ja/firefox-75.0b1.tar.bz2";
       locale = "ja";
       arch = "linux-x86_64";
-      sha512 = "65f160d4070585081933ef513cd3731ce9411cd2f4bd67e03c2062e4e78968fdb83c3f1f1c6b7dba60e4469d8fa0cfd645ebd3dd526dfd6723585c8c0285e733";
+      sha512 = "729e4f8a8de4b1b0cde7a1a624561cb3797dac78074ef76f30c65f0d2c194dc123059ebf57d3ab03bcb513f111ca619e85a753a2ea528d7e187020d6bf460076";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/ka/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/ka/firefox-75.0b1.tar.bz2";
       locale = "ka";
       arch = "linux-x86_64";
-      sha512 = "0bc3527453edb9b2cd8a23873fe07533d24c42dfe09a363c9cf1c15246d2df7f48ed758973f61dab96d01ff49ebf2296e30c2e9a61d8f983a4b96c66020cb7a0";
+      sha512 = "6cc9b46a25c3376e2423e4d5c5b24e130cbc2df3a7a196650bbc0e0579f70f9da9a0d05859f9782b117fa17ad5b0fabe15db21f14a99af7d71142ec08e204797";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/kab/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/kab/firefox-75.0b1.tar.bz2";
       locale = "kab";
       arch = "linux-x86_64";
-      sha512 = "8265ee36ca1e9cff1ff8d1a5c73b9f1cf83ccf0ed8630eb325c7c405637a7b063f57a022c713641fc3ccc90519c8c3118c1e7a1d01dd652ec6ff94aed0b94760";
+      sha512 = "ea3e89ceee8a5354cf1ffbec9ef8ddbdff85a0a673cc12df22edbac916f7f3183b77701e76397908989a83ac9cef98a1c95a82ba05d152fb0e9709154d30d7b9";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/kk/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/kk/firefox-75.0b1.tar.bz2";
       locale = "kk";
       arch = "linux-x86_64";
-      sha512 = "fddf25841f28c21534b97722c1c1a20e4e12c9e307c1f6dc3c05d3d4f78f47a20d740d6926ffac5ef7445ee1cc44c3d681d64ab1daf63de35901159670b75898";
+      sha512 = "2ced2677591f0e2f1f8ac64d9d632f45ac3af688bda9df0d8c8e5a235dcdc7df57736b5970f9d1d9890435ef060143a3d2542d39491b5535dacdbf58fa9d54c0";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/km/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/km/firefox-75.0b1.tar.bz2";
       locale = "km";
       arch = "linux-x86_64";
-      sha512 = "06c83080f7f6f8ec6fe7c14a9527a1c7b093bb404a7b666ad9a7d552bdabbfe4ba730102dde5e3cb45aba02acbcff4a87b8626515c8a4e8564917d0e7174c74d";
+      sha512 = "34ec5a6528b58e70cef9404e23bbc8aebdcce659128c80d2c25ba88d751dfcaa8f1c742622cbb73b00216e22765c63cda79424ef3a99441293ecc352670f90e5";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/kn/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/kn/firefox-75.0b1.tar.bz2";
       locale = "kn";
       arch = "linux-x86_64";
-      sha512 = "71f297de1b199fc944f5243c18306a4be743ba24ced5ee345fe0f7f2060dc7888cecc3dd5a2619fcbcf818b0986156a3c5510168edb03f43302e492bc6e1d601";
+      sha512 = "cf2e67de69f01cb393ac2f8463c54433ed90184862d8864753cc303c06b4ff59b5f9339c726feaf2377b241e82e96b09a2500f351878c185291a6cb975f29552";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/ko/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/ko/firefox-75.0b1.tar.bz2";
       locale = "ko";
       arch = "linux-x86_64";
-      sha512 = "e50e8d48ffc1e485f3aef7695182523ca961ff87565e02c9b117564ff6bace140a4b7302f17697f4cf06eaec90c4ba1c3a5f0ce1c233c38356bf62926f6b8d2a";
+      sha512 = "ea4f6ba196d4a4cdb2ba09fb844be5c6cf0f5cb5e45f9138a924540afd9f93cb0aeb755bfb62d42f0ecadd37711489f21a2829dbec0045f5d1eb8504b4d37e13";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/lij/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/lij/firefox-75.0b1.tar.bz2";
       locale = "lij";
       arch = "linux-x86_64";
-      sha512 = "390779690a4d2597cb3e6c25c05ca71300913c0ea5ef6b134df0b00a0042c7de1136bde5fb21579c77d08760e4f5c1dcee137449c73de01ec1ac8679f6c825e7";
+      sha512 = "b62d9bd17703e57cef4466783b245ddc2c442453f81d754860b716ea9bf5e71cab4af832a870a639614d5fa4a110f08a50fa2781ec3342f57c94d78e63aa6b40";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/lt/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/lt/firefox-75.0b1.tar.bz2";
       locale = "lt";
       arch = "linux-x86_64";
-      sha512 = "e958dcf6eccc7007af72e27ac7b09478ae693caa9a8a05d2d6a3a35b06b0e7beee53f0f0ada8f705b675a5706c4856415bef936bdd9b8f86f4299e5ce7fc7f77";
+      sha512 = "a4002e8c94c72c9e60d2a150d5543c1e97b5fc1468dee16e8590adb32720282a2cb5c418d872fc20354c071feab4e63f93939394658b3018f5ccc9844f30b3f3";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/lv/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/lv/firefox-75.0b1.tar.bz2";
       locale = "lv";
       arch = "linux-x86_64";
-      sha512 = "90310d8adeec65790ad693cf4bc8f05748e9dccd383eb69a18654efedd2db923c4042a753cb9c7e9fc5c407f8162298e5a48b5bc7121b6dfe25ffebf36c81fe5";
+      sha512 = "4045cc9c65eb939c8a2a8efb735cd40e26c57abd4d7de4b5c40816dae3ec43e3ad9470b56729a186e8c059848bbaec91fd65fe06330e29b2caf044c810819792";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/mk/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/mk/firefox-75.0b1.tar.bz2";
       locale = "mk";
       arch = "linux-x86_64";
-      sha512 = "6a77d2a773ddb39ed6af1325150a178b984a6bdc28b5b4f4d5fff00d06c84a65d240fdd971d8d97c80784ae4731fca699bc01d6193abd172c53691d13016e073";
+      sha512 = "eb66a7c3bd132b08ca7a06874686ee1bb45f35d192ea7bdec0115858aff167d25f766e7b832db5452884cf5d0a68bc56f15b3a0e9aa8d293bd6d84d2dd940431";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/mr/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/mr/firefox-75.0b1.tar.bz2";
       locale = "mr";
       arch = "linux-x86_64";
-      sha512 = "40354f1c59f7e894eab5eeade492ae7031a3198917e1516b44b21e73683f7bbb40622128541a8adf82429a38c03e5a7283bfd82ef210923e4052fa202d823d2c";
+      sha512 = "8fab3a2c7362f677202243b5cb64f2d1bb835c3cbea714011beef9f17c94368b3ec77323d5935270148691b3f083e8a5adbb32e99adeb1b8fbe416d520546167";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/ms/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/ms/firefox-75.0b1.tar.bz2";
       locale = "ms";
       arch = "linux-x86_64";
-      sha512 = "efdb8213fe10612c762c97b70aa820186dc061f4ff2dad4ce574252f1ae3397baef4e42afe9a47e7e0896bb7ad14528fe89b464a954912805cf1d5a0b4996066";
+      sha512 = "6602ef9545f92a9687356c0723b810fc114d41848dfd8116f20261b6cb609ebd798bf14bdd25ab353c3404d7185ea25cfe1eabfd5e16e7f4c3d7211ba588e022";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/my/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/my/firefox-75.0b1.tar.bz2";
       locale = "my";
       arch = "linux-x86_64";
-      sha512 = "15f72a9135cffe575402b863c10c7857f87ae720724b12eae8b30d8053a79b382268ac88a3864e8231bc95fe13999aa67a1f6637990bc58e7c2e9daa830d7587";
+      sha512 = "97248d91aceb6219c607edd841a3bf58cccf33e88684c4de110f6986be2b8e8fb1937ffb379dd4d6061dcd934b7f24f99febcbdd5717d3ba78b50439ecdcf1cc";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/nb-NO/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/nb-NO/firefox-75.0b1.tar.bz2";
       locale = "nb-NO";
       arch = "linux-x86_64";
-      sha512 = "3783f288037f2f340fa950d3d353e74fb63621fc8b6d6815bb28594f5e97709c2680dc62a4f5fb57c9dde5da4a94274159ef2ab4d23db9d2fbb961b7d44b6aa0";
+      sha512 = "0a30a469b23dbf45193d576da1410c142d2a273d85d8a7ddd0afe34507559df844ddd56e79292fc1325d35f8da59c168f38cc80c906505842c807570a38319aa";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/ne-NP/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/ne-NP/firefox-75.0b1.tar.bz2";
       locale = "ne-NP";
       arch = "linux-x86_64";
-      sha512 = "022fb8cb29d49acbff49c32f708fa9ebf6d8722a1dceb498595c6092356594fca4038852e6fd8104bbd3a004dec942bdf4b2d1708c8bdacc726b99a9e4afb269";
+      sha512 = "22d9f12ead0dcac7314551d21fa43c0b6ec663e156eb8a91cfad7d101cc26bd6e825c9d7b08bad5a06049953a747fa1cc4a99b3b9be100a813191785accbfbdc";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/nl/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/nl/firefox-75.0b1.tar.bz2";
       locale = "nl";
       arch = "linux-x86_64";
-      sha512 = "3251d7d07ac50b960aad41a0db1c6b3a3eda22e983b264a72e37d7c0b96206ab51f9e74c401058092e15f3fe0676108b24e5d9df111b8bd3562f78fc3612a399";
+      sha512 = "77ed599d1b60acafcaeb3783eaa58f9b608cecf5b666f01dd8b87325293164f4561a3c6935fca083fe786ffbe57a9d64aa2f65a3a8be1d37b2e4c53d471182c7";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/nn-NO/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/nn-NO/firefox-75.0b1.tar.bz2";
       locale = "nn-NO";
       arch = "linux-x86_64";
-      sha512 = "666dc718d9ce8d67a0f58a48a295313800d59be4aced92dc920b601bc53961e01b197a0bfe212c93034544342ce7e0266758e05944c9e6b07fa70ab9ab841534";
+      sha512 = "211978014d3e43f964d4da78291a0f600e78dd118367d867124b558e33f1c433884faf2f051fe2af7d5c39453213b15a38ae8697a0c3ffdd933fb17e2ec63335";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/oc/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/oc/firefox-75.0b1.tar.bz2";
       locale = "oc";
       arch = "linux-x86_64";
-      sha512 = "3ee9a3f47c2b48980a41e2205b45c837f9845e6cc21858cacea1ae5797abc4e976e1e2e1234b668ddc8ea67b58cf6574ba6ec5014b2c2f044f409db1c5f9355c";
+      sha512 = "82763f7b79339f5c0b5f999ec824226ad9875f821e2804678d603268b24acb0233690220fdf43eaacb18899172e25b01ecfedcca11c810fae9c48a9931aca055";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/pa-IN/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/pa-IN/firefox-75.0b1.tar.bz2";
       locale = "pa-IN";
       arch = "linux-x86_64";
-      sha512 = "64a29acef9d3f98780cecf05cf85b7378f2abddc3369902dbe3ffb663a601a277392f770cf23a0eeb08ad57c91077bf642853f352ecc5a98e766bffbd5766056";
+      sha512 = "0f93023d35cbd17cdbfc450b6a11ddb2014cc0e5c3fad1b11b9578916bfa7a79f9193a0803283e76ee94fcce652f3352d87271729b7980ee2e661261fa703603";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/pl/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/pl/firefox-75.0b1.tar.bz2";
       locale = "pl";
       arch = "linux-x86_64";
-      sha512 = "0ff50314614b7804e558695e8a5ed391e72693bcfa6b8460909513218011b3253889dc8b9cd9cfe3eda8b1af9b58c3285c1e522b5f9d28ec0356f9eb8d46a4d4";
+      sha512 = "5b51c2d334232ed850aeeb28f07c147bdf6b8b91b3c77a38f6b0a3c90fb0b596c2ed5b30d602aa0ee75af58d01147eb6d6e667a23537518f9807cbcdc687df65";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/pt-BR/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/pt-BR/firefox-75.0b1.tar.bz2";
       locale = "pt-BR";
       arch = "linux-x86_64";
-      sha512 = "592c4c530ec99b6923994851ddf9f0d18a5bebdc1f9a4e44e911554ac6538f7533fe3cb384c9b75b57fb4d6bca9c2cfbc26d271d819e4ca3f6315d7e806b0034";
+      sha512 = "91ee98e3e6a42d369c8dee1a538d12efe6568fac699126c88580911ad5ab30afe0e56b51e6f539fa7b51e2dbbbc4cea315dfc2d3492a1140e19d140431225e82";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/pt-PT/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/pt-PT/firefox-75.0b1.tar.bz2";
       locale = "pt-PT";
       arch = "linux-x86_64";
-      sha512 = "22a5bb732194dd93f9846d943c4363eecc24f1649ee35ebb9d469d244b6e605d6c97a8226f0e0a79452bbb2d1754f283ed2024dbbe9a20ee244fa1ccb3723fc1";
+      sha512 = "4e20eacfa63c122040f588d8b758f789cf89bddd7bb7d973a183fbd5eb444bcc9ab4f867031b37bd710928e80122389fbd0c5e909650f38cd275325ef7d9f772";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/rm/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/rm/firefox-75.0b1.tar.bz2";
       locale = "rm";
       arch = "linux-x86_64";
-      sha512 = "dc5573246fcae843d26a54b3e5a3abbc66e6f173043b2b47f15dfd18861c70548488c0147eef2e8dfc31593f585f39d7c0789525c93c52952910ddf81bccfb47";
+      sha512 = "1422f718a6fa101aa89053f0200a00bedf1c98391b6e54022a17f75bb05793b86fcc1a323cdd5ee32dd6949f334356c175f7caa41901a48e9ddb8154c38841cb";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/ro/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/ro/firefox-75.0b1.tar.bz2";
       locale = "ro";
       arch = "linux-x86_64";
-      sha512 = "807d87530725d4a0fa45999ab1ed62b983d5fd875b400359834e8ebef550e1165b178088cf576f642cf114f80991f71946b413c0aa3168be75e7a6dd63e424da";
+      sha512 = "808aeae3d73aa4284699fdfe61bfb732e3c9282aa12d8994ac99f5e9450f3e3f59fc8bb141c2cb62a32c9c523b89fb06511dc4b8252f670d3155ea08c1b4335d";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/ru/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/ru/firefox-75.0b1.tar.bz2";
       locale = "ru";
       arch = "linux-x86_64";
-      sha512 = "198e0ae1e125f77cde10c63e441c8c8d78f44f70806215ee87124ce330605d2b43df6ba7d55c1dfc687cfe89219d80489060fc2ce1651025d8222fb2f1d53d43";
+      sha512 = "958505e1c484c13b333eefcf685a387e73143485a103b9dc98f46b8c4714b73891ff6d3c9e9cf60f176745cd3c0effbc242d06143ae9df6070e1af95a457db82";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/si/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/si/firefox-75.0b1.tar.bz2";
       locale = "si";
       arch = "linux-x86_64";
-      sha512 = "7aa2238826ef3bb785a8b4c42985ecedd7db257893e8a8e42b8d505f92d26b7aa2e7930bf039a5b14c10461a7fd99221b8ad52a185050743326a60330f9b4652";
+      sha512 = "5aabb78e02f1236d9cd75a06524c2d955d4de142d15c501e4cc3df9612c3b7e719cf03eccfbc1aca5aa6e90d221facb6b832e3f3a766fdd57262d5aac795dafd";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/sk/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/sk/firefox-75.0b1.tar.bz2";
       locale = "sk";
       arch = "linux-x86_64";
-      sha512 = "67932db0a5f35acc1506c1683e36bddc77f5895142e36e9b52014c3d94ef1c1754f6594c21f65ea326dcbc9028aa8074eeaedaf7e7d635d9603dea12ca4888b0";
+      sha512 = "eac1e65f63ec3f98e2e7577c74827099468d69e8b3358330cc4c47be80ae77c0bab57a2d1ceb985a3e6f515945c6a7cd693ac6430b38c9417e1e82fc67b667a1";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/sl/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/sl/firefox-75.0b1.tar.bz2";
       locale = "sl";
       arch = "linux-x86_64";
-      sha512 = "f4320bb5c27b34fe49e6a7079f4dc56796de1695ab66314b53ed4ea698653cec76767ef06b8f1950dd87f242e314e47a160193f5a7dc5a3f2a47fd2deeb08923";
+      sha512 = "be310f2053bcb5760c65186e1a05bd8661c4fa5ebce9f06c2f32f802e8e381aaea43d5d2e281e8057250721a9071f9a633757f86a6b04c440a3907a58548a2e7";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/son/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/son/firefox-75.0b1.tar.bz2";
       locale = "son";
       arch = "linux-x86_64";
-      sha512 = "98adcce25abe6283b5850e0dc8c7a725c4ba19977ff1a98ba7de2bd005f2e6fccb33a8a1ba7acb69b863d4feb008f367689f73afff258395a6ded68cf8784509";
+      sha512 = "3ed86b7e389090e5ce8c6b3550f87b1b8e529fbad1970d135ff2f29b35e004dc8123a67c370a9a7265f6ac76b8e907ef9b5db5c88422c55ac7c04e29135fa9af";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/sq/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/sq/firefox-75.0b1.tar.bz2";
       locale = "sq";
       arch = "linux-x86_64";
-      sha512 = "3667bed238344f6d78aaf573cafdaf15167b2a075a3fd36d1323da43034dd55e69267fd375ee7f893bf92611c391ccbe1787763caa3a3d89f1138d60a3ade5e6";
+      sha512 = "24f821b7f9c444eaa24893a2c3905653c1ded36c06dc97e6e00d9aed32fa24aacf48074e0560c6b8309cbb6422965fd69c612157a7de0c34f23073c264a513e7";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/sr/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/sr/firefox-75.0b1.tar.bz2";
       locale = "sr";
       arch = "linux-x86_64";
-      sha512 = "a27f206d4387217fa2612921b7b12cc4b2e71756c6ecff6300bb54a4dbf5d99f02125f0ae5d287f95d8703d7c5d29b7a67ad72c4eb89b7289e79dc5f69f2309c";
+      sha512 = "4d538ab98f512887975668a6c6f43264ffcf2c7c7d39738ad2b47d773514cc1fc886a7a8eb8cea3d4b3d73fc27cb2111e6b6fc5c5624e93a46756acbe4368d76";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/sv-SE/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/sv-SE/firefox-75.0b1.tar.bz2";
       locale = "sv-SE";
       arch = "linux-x86_64";
-      sha512 = "67951c0c54c774663e63f39c8dfe378f3980e23d78d3deea1afa20d009c997a8a88bebf0b7eac6c0836d5fea5629ece0f8b6a21f636527cc253737855ac107f7";
+      sha512 = "dd9057c97c04d813cbd35a8dd3ba6edf09033c7a57ae358ab6103a8780f284e47ebbcc9e2b888c2270ec7bfe503b9dbe0853d7b05acd7b0e671beeca2cb34973";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/ta/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/ta/firefox-75.0b1.tar.bz2";
       locale = "ta";
       arch = "linux-x86_64";
-      sha512 = "3506ec416be51410b5c0134b8a88cf4e8945e4dda290cab6d3e4101281cfa8b7b7976a7410cd53d3cb7de27e07b9011fc6e4f2d1ee9908c338987f17a5fa1b3a";
+      sha512 = "ef92dec595e0dc9f6a0f327646e19f250f01267bb4fbf307880b371f95b54cc57e02f293619e42d2850a870e8ab47fd81dcf4193147ff1d811589fcfdb6a190b";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/te/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/te/firefox-75.0b1.tar.bz2";
       locale = "te";
       arch = "linux-x86_64";
-      sha512 = "b61d9497dfd7d056426e0bf0f201a080cb0d967edd8371f58cc1e7a6995d1b89616c291babd98037d26b849109212e3d64f95350e620e96e86d50c8b338d1e20";
+      sha512 = "dda75285ed4a75311b08cfa8347e4f39f16291a622ddd2a4d9e57ffb1729289bbc5b8c51dcf60b3e39a633aeaeb0b82ed638ee4bd20937d43446fddb9cfddcc4";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/th/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/th/firefox-75.0b1.tar.bz2";
       locale = "th";
       arch = "linux-x86_64";
-      sha512 = "d3785cf1c53b76bfeb59e7877f100894072c398eb2f10af7931c4566d31dfb19ca940915bed57b3f41877e11b13edabd72490a5b3403eee80ae25b1f0ac463a5";
+      sha512 = "65dcb04fc77cfd1e3084ae6c9d373131729804d67e8bc2a363224d4461ab2a7dd32dde0677b064c1aacf35f3e46f5a1a92f1a5abb7631191914cfea25129a5f9";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/tl/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/tl/firefox-75.0b1.tar.bz2";
       locale = "tl";
       arch = "linux-x86_64";
-      sha512 = "129dd2beaa8384edcd8191d8dd8aba48a88af4db7794838e9f00ed169dd648d249e543e603d073a4b02a842062050b3787a528c780986d4860b2fa19a3149bd7";
+      sha512 = "f873be47f70279ecc730468f0c5c28ce1c634457bc020511b11e8234057a0c892aad20542680488c20b0d9de2b04615815785884c8c5742779546be730dc5e9d";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/tr/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/tr/firefox-75.0b1.tar.bz2";
       locale = "tr";
       arch = "linux-x86_64";
-      sha512 = "16c22d6f09744a5ac8fd9010dd3fc2b8ca02e8a91246febf4650c30ddd3887f5761725e45cd00e6414a9710bcaee8b3b21316e649f155a940332b92b8bae1914";
+      sha512 = "e9b339b40e1a8dfab8625d3cb6fd03d3ea03b8eb1d5701b72771b2a317a004adebd2271e7fbcb9940d6745021617ed4cc21d68923259aba105583505136e0b18";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/trs/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/trs/firefox-75.0b1.tar.bz2";
       locale = "trs";
       arch = "linux-x86_64";
-      sha512 = "a354edb96d700dd49d29a0f9f52a512b64c4a59cb2890ef5f9370315b093fa1102963f9f7f64cbb5c64c01ebe4540301f7f0c35b87ea285e51295fafa2957bd6";
+      sha512 = "b227949e08e9c2eed1bf98f337ee42664fb4278f0ea8c273f4ed379915a1cb59def173041a4df0f14f45f00905814e0a42f5c7ac23977063e6ab00cde1a6e5ec";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/uk/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/uk/firefox-75.0b1.tar.bz2";
       locale = "uk";
       arch = "linux-x86_64";
-      sha512 = "878be9faaf1b7da3a6589b0e27f669cc76d7f3bf175336e8720ba497171c61e48cd2ca3e633a269a6ce5c54e8396332f4d2a00d369111dd6a7cf99abdbd7a393";
+      sha512 = "7d2d4b8091a28d53ba99a5b0df6eae4da434bd795d3215af5b8694f33ef8b566a5d1d2bbac0d195524bf090029b517cc22cd2038eeefd00a312a0d7b7f87b1fa";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/ur/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/ur/firefox-75.0b1.tar.bz2";
       locale = "ur";
       arch = "linux-x86_64";
-      sha512 = "649e9e6819bba10a8cfcfe0c5265f5cc911604f20f4aac0093f8015cf17b234d0a5c6644db2164dbcbec818502115d8604c1cbacf86b6f47dd5f845e3b1e8381";
+      sha512 = "75699843674682884e87a222bfdc2c74d0ab4a7a3b2a24fa3859d26c8a82229a0960f38de9ca16f75818271072f7a64ca6f602b3d8912827a691a19a1f66b256";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/uz/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/uz/firefox-75.0b1.tar.bz2";
       locale = "uz";
       arch = "linux-x86_64";
-      sha512 = "6f51ab832cce2308ac6f98ce98f76237bcba3c54b54d0181dc426f82c99133cc497713baaa7edf1b72e1626b83cc03344da86c1451090bfcd8d69fe17e10ac4f";
+      sha512 = "d0a25468bfe4820938cd131fbd3255265b7c7db512c22754a7b99180618722a0a05f827f93ac9b59bae0f975ec21eb1cf56b7c324abfe38274ec6f4e675e7f09";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/vi/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/vi/firefox-75.0b1.tar.bz2";
       locale = "vi";
       arch = "linux-x86_64";
-      sha512 = "22d0c2f2a6ef01b623c491f771c7556e3beac3b6b7da0cc808f4dcb1fe00e9e75b69d911754a9430d4bd1d05c6269c640744c0414e102d2cff2fac06d280d188";
+      sha512 = "58643f957c20cd6bfa6f0d208145439014dee1eec43ad4646a69a97023001f61a2571d158151e0f357ab05c1f818ae90def1ca5981f9eebc14174ea6d880b27e";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/xh/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/xh/firefox-75.0b1.tar.bz2";
       locale = "xh";
       arch = "linux-x86_64";
-      sha512 = "9c08b403aa6d5234819397c4ea0caf28c463e6884d28374e9adfdd02d8f2bcc9e07dbf1f3711ab314c7546927009f305849cf94e1d1582361ca1a04c9a937f28";
+      sha512 = "6f6aded2a17f38a54cb549f398ab5c32fde5beeb5dee783832da01881da0b1c972013746e1646b3742657304b99e22c0e4d7a29d64b6765fd17b20db88f79838";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/zh-CN/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/zh-CN/firefox-75.0b1.tar.bz2";
       locale = "zh-CN";
       arch = "linux-x86_64";
-      sha512 = "f6a869a6192050f79e1803d99c00197dd14814536df5ec6898bf130707dfd48fc0aef909b6e63091a87ca528800e302f74115084e9e5f1920fb981ffd92ad655";
+      sha512 = "c1df769f851c68d14cb69ea092bf006df7fe38620f32c197853f1a8676d3122f1f65d7d9633433311d74de6d8bb1def0a1f81196c0c60f2b32182ce808bc6533";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-x86_64/zh-TW/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-x86_64/zh-TW/firefox-75.0b1.tar.bz2";
       locale = "zh-TW";
       arch = "linux-x86_64";
-      sha512 = "c250c16a67fb624d19a2d803f78ba7b06099ecc14de794c36df3660a8b3f62300cc65bb493f7edf23c3888aafbe83f2a352b421b756659ff2ecf567f040ae2fc";
+      sha512 = "152eb293b6106969eef2ca3f4e6871f5a938f1c8d46cf3435d3cc6d64107d62d4fe72537b49b378337224214098bec62eddf30061590fd9013ce95be45e09311";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/ach/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/ach/firefox-75.0b1.tar.bz2";
       locale = "ach";
       arch = "linux-i686";
-      sha512 = "2bef2060db18e80389b486cd8e245c1922891eee067ec1e38c941416873e9b82d3ed8e1c013acaf665a017e0560abf3262c5d6ccbfe5042b017f3eba64006ed4";
+      sha512 = "2a53535fba728f186afaeff3cf88283e177227d71cfdab248cf86ca71568f4fd647f4ce17d8e8098c47991e64f1feb51f92a68b0def4c715e35ea99961c9976c";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/af/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/af/firefox-75.0b1.tar.bz2";
       locale = "af";
       arch = "linux-i686";
-      sha512 = "b01f3bde1ecfa9a704b3efd9e9ef5b2a7026494ad480b4bf5979062c2d7f59b894285187384fa40bfbc6020d7caa4f80f10115fd5ac102797551a6f746021f37";
+      sha512 = "23012078b396187a5d798b373a6faeb5b7ab9d950e97a17be30ce3545ddc57e7f354c20214706c318a4a790ec6dcd744229a79fdf3329651fc44770c044e5bbf";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/an/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/an/firefox-75.0b1.tar.bz2";
       locale = "an";
       arch = "linux-i686";
-      sha512 = "b619e8ea179608aac125f774310f11dde8b128a6b9c8676de0d06e07ae1a869c5b0e865fc8c12def7b8f90da3934b98a36ae36c37e01e518f7fd244926f434b1";
+      sha512 = "30444c64995dcc9b9b1646f9dece3aa73f35b77fa389d7c62c3c914abf452adaf29afb40ad715a7f21d444b731651539571f67ee717b42d48a71d6d15518793d";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/ar/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/ar/firefox-75.0b1.tar.bz2";
       locale = "ar";
       arch = "linux-i686";
-      sha512 = "9686d1c78df1c10fb81cc1ac37c369b6a79d0e2da5d2438066b293f4d7660b231e36fdf3dfcb2d12382b8fa221fb5265e432c8b4a54c78c17a8c7b34f6246873";
+      sha512 = "1225c7709632701973cdbb2dbc31511421c762307c7fa6daec10b0a582e7376a8edded8d105427671f83af9329b583ec1e8d9df785cd2899873e2c13ab295dfe";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/ast/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/ast/firefox-75.0b1.tar.bz2";
       locale = "ast";
       arch = "linux-i686";
-      sha512 = "35e854749c4a6adac603fc40e5b742f26f2993ddf93fdfa04be6fd2c6228511445ace9fbb5dc63fd57a66c4723f209a76e226cff6138cf005eb2229ec8ef7a3c";
+      sha512 = "1968f5b57efc541507de3a1bfcd3390fbd7d89fe1403d821d9d1c793ca84587155c407e53d5723e01f1207d53f0c4ac69c69a39757053ac385b34b840556bc34";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/az/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/az/firefox-75.0b1.tar.bz2";
       locale = "az";
       arch = "linux-i686";
-      sha512 = "fb79707f2b0a0b4b5ec46f3315aa4d5d447b869dd99aecdda486f1457fb482cbf1debdea8c85bcc4852b9438cba105be4f29282c56edd4d27603937a1d5a0d5b";
+      sha512 = "9278ddb470c6559e168fe282828be1943094f1749c0e50d07e87dc33359226c39768f3e38399c2b9a11a80bebbe7c7cc0c5242ae189660d11eff1642d979e365";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/be/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/be/firefox-75.0b1.tar.bz2";
       locale = "be";
       arch = "linux-i686";
-      sha512 = "380edac8095f75c40ef4b8e73c8a863f09210b76b8a27fc7493340c4e7138d0de6896cf4c175bb682285afb2e92b860f485de58c834ba364641996e71d31dd83";
+      sha512 = "24051e7ba452f535ab89025f4c0a0957d5262a374ad616b330393a8149b77d62c4534ce313f5c3bc1c7a2aedb53d339e48d644c27537e36fbd0e1e17fd49a21c";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/bg/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/bg/firefox-75.0b1.tar.bz2";
       locale = "bg";
       arch = "linux-i686";
-      sha512 = "4993499c59be169a8aca95133d28c76be1763551624ea80d50e7efc60049ec080a4cb2d7e79f39a337f9ed257e405de64d0c6f569cf95cec51a9f5eab8c2ad5c";
+      sha512 = "a81924afcfeba2645bf9b3afef6907fe820ae6b32e98fd155bbf54a6ed6f538299b603339cdcbdd1869ea061734866af08411ea07dbf4945ffd85fe76dc462e5";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/bn/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/bn/firefox-75.0b1.tar.bz2";
       locale = "bn";
       arch = "linux-i686";
-      sha512 = "5ddc7fe2a37584647baad6f34629cf8fdcf73f15b2e6ef9158a0676c0c62316d063e38a2167425678c2f6ea1815de171d715f11ef668e6662c75a12dc0e60ba6";
+      sha512 = "4543c57587cddfb02e899ae63d2cf1fbb086f24fa817fc03901366e2b9510b87d0e1cb925a648eef57ed31f22c3e2b1aba94431a37f1e0635078b992b0b95099";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/br/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/br/firefox-75.0b1.tar.bz2";
       locale = "br";
       arch = "linux-i686";
-      sha512 = "40787e7cd8d380f436b711cb1bdd641ee359cf73f62502a05a09ffa9779b3256e4e4559aaea44fb93531e885edba0058cfea81385e75fd3521d42e331876e530";
+      sha512 = "97718eed94442c53a9d0a74577d0694f4d0893363e7350fe7b5e7b1f489bce49f5666f3a7fd3890ae643eef26583487d67faf13872ebd857c4cb3fc00ea34d8b";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/bs/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/bs/firefox-75.0b1.tar.bz2";
       locale = "bs";
       arch = "linux-i686";
-      sha512 = "6678da660c4e6e643ac2c283d2d610dd39c379207ea033182602c139b1ee28e63c77258e297e8f90461e7ca94e88e020b2f40d6a9998b341fe5962a05fd088a9";
+      sha512 = "4eb622f18220faf7ac18b71b4993f52ed93e5615f18d1d26cb7c591e84f7ed68085a9efbff7fca903257140c7b57fe7047d985a082182a124d34d19c27603d88";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/ca-valencia/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/ca-valencia/firefox-75.0b1.tar.bz2";
       locale = "ca-valencia";
       arch = "linux-i686";
-      sha512 = "d9fa912e73614f25d88e793929a854cd6235a2b7aade36491b310e808273b064d22dbcee744bc661b3b88beec3e571f7b7f61703a4fece5c536eabccd4e29e77";
+      sha512 = "867511a0e3c7ada44807d0d73eba1c91c66becc78afa68bf47fb54dc22f64dd60237204baf179ab0dad4cdfcd2ededdb3387687dfd40018d611dff0526f678fa";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/ca/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/ca/firefox-75.0b1.tar.bz2";
       locale = "ca";
       arch = "linux-i686";
-      sha512 = "f9683ca897ef7b643b4fdd797ef50b54c94c0b02eb98b2e9740846cb54a378d26f876d1475310b00dc359e4175f0c2950e0e4aa61482715de971c1c67d3d3c69";
+      sha512 = "67d6f42dad5f13b13e6239d0017633f26b6bf3144d03960c4b2153665bc66bdb95856da58569b7aa520cf6a2cbb08557c19e6b6c5ce82445ceee33c0331d1331";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/cak/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/cak/firefox-75.0b1.tar.bz2";
       locale = "cak";
       arch = "linux-i686";
-      sha512 = "c7bec2c6dc6b7773faef2db528b1d81877d24708a56b3f9e922f4ff4838777e304dcaa2ca8ee4d2c4f080a84737765b9b808e07c9ded0aad0fbacb78dea0264b";
+      sha512 = "44b38b030617d03174ad4a35d36d0993aa39d2e2c0d3e95d97131760e1f7a05a87c5e8e264e62da59d10f5f8e75eef6c44c06df2199b668e04470e3ba8c58c3b";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/cs/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/cs/firefox-75.0b1.tar.bz2";
       locale = "cs";
       arch = "linux-i686";
-      sha512 = "9452fea583922f354acf3e4d975b05d09890f07b87e2feaa33231ccfc160ad602a8a2086581990e1e8ae42867e84df6a067b4dbd228d04af38265b08ee38692f";
+      sha512 = "1de7d5243b795ee82adc89c0a2a55cfe1f3a67efd830e51fca03c605b09ae3a3543ae948c8c86ad4d33297a000e16f08d54d966a2cc1b22011783060950a4a75";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/cy/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/cy/firefox-75.0b1.tar.bz2";
       locale = "cy";
       arch = "linux-i686";
-      sha512 = "22f1eaab43e628e78cffbdaedda170a1e9db23a5a7d979af51c7cbc8bdb99fcd5322c9cef6530e5628e76cae8a523020eadfc5cfadc9fe68d8775e9162755afe";
+      sha512 = "1a4605749a52f0f6fefe9fccfc96cd5c4d57767fffcc45491ff6ae412ceda2f4f3c25dcc92fac437bd0ea978f893ba4e5a1a8c4c12946c70b6fe8b9e263029d2";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/da/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/da/firefox-75.0b1.tar.bz2";
       locale = "da";
       arch = "linux-i686";
-      sha512 = "ef0c543d4bfbff04a56d4345be7a46554b2c3c5dea0aca5da2462075511bce8534bb8cb25cad562bb6530347e68fbdf411b6d4a6851cb0b4af4845b9cd1a464e";
+      sha512 = "abe7fedb6a87887f44922a39de1afdd4c6be9e52b07ecb1f4a88a906d3cf7d33cdf67e60e3441b7e759366e8f1537c92578000d805e75daada3e730ef351afd8";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/de/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/de/firefox-75.0b1.tar.bz2";
       locale = "de";
       arch = "linux-i686";
-      sha512 = "b80492fb179cf5e94e116dd56fb5256dd6d969438b5d9dda7b53ba3fea358635147e362f401c57d2cb27a87c6e56aab936bf6afc65b253efc3fd39a8162e84c7";
+      sha512 = "25bdcd40f0f918ff076b6f9c1792b5735637b85a0c7f947e39b99d7f352cc7fc874d17a3bf2d1262007dea3bb75136bcbe1586c944740b3f47c75ee2b1ee9f9d";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/dsb/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/dsb/firefox-75.0b1.tar.bz2";
       locale = "dsb";
       arch = "linux-i686";
-      sha512 = "b4010803b412d7ea22d9b9a4fe1647f3d8e3eb65e202c696b86bda5848688ab0126d840660c9f604f4a09c17d2ab00ae2af61f7e7a697cfc0531b4849f5faf51";
+      sha512 = "6a13613b02c4a624f65c281314cb3da357da3930afe47efdb101c85fd9202cd821b484198105a20a852e436523357c111ae6657529e00ab59d0d1375d319d03d";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/el/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/el/firefox-75.0b1.tar.bz2";
       locale = "el";
       arch = "linux-i686";
-      sha512 = "f28e346a955520cce0d5c1d87f40b30d124b10f157e998b92f8a3855070dbce8cf9567ea9de768c01d09d6ceebd8a9cc5ab59f5477bc7718c7b35b5b01f6d33f";
+      sha512 = "ae9561963759d55fb19a3044f95e3b28c4d2a22994003fc2528c0ff3ff6fc0a4cbe732b5cdb1383ab929efc434e6d6390a08cc0727ca22d3c7213ac1b2a55cf4";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/en-CA/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/en-CA/firefox-75.0b1.tar.bz2";
       locale = "en-CA";
       arch = "linux-i686";
-      sha512 = "75a108b154523c239a63a29f25cb7baa77e677d33c9604a5de2f37737fd584d54a4aab7753c033ef4b7dec90b7a49c552d4b62b2516601c8ecb861055c57d608";
+      sha512 = "592d10a7b506fd7a31766d4cc05e06096eac7668f170674d3352c5cdc010ec3149e68bf938da2383323f2f868edefadbdad1226b6b4a0f9566edc63d2aa47cb7";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/en-GB/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/en-GB/firefox-75.0b1.tar.bz2";
       locale = "en-GB";
       arch = "linux-i686";
-      sha512 = "8fb4c5d08710b9ffc274546a1319f682fb3e7794838f136f9fa92aad2e64c933b4f7f7c31361423db08cbc74de93dda6396d3217294a372de33b39e9cb42588d";
+      sha512 = "2626d754ac5b30e423a2808c6eb6e69db670fda66ff8523ebd8982a6e77610ad16232cdbb0d7b8f17a2f84e5ee21790560addc84347983d2b4d5a8aef91b2d04";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/en-US/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/en-US/firefox-75.0b1.tar.bz2";
       locale = "en-US";
       arch = "linux-i686";
-      sha512 = "b378d392693048a2d6be34289e91cd1acb33d3eebca999ad4c5b1bdea08606cfa9ff538d752d403418c9ba30d26266c0ce775e845ab8a6f837f590b3ff064ed9";
+      sha512 = "4c3482a0abbd0b784cdaf5f4700f1c836936c164caae33f1c11b764f467f0c27f6121c9a5ffed08d64d1c5db68c12e70958f1a3f4589bc96703668a5da750f0f";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/eo/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/eo/firefox-75.0b1.tar.bz2";
       locale = "eo";
       arch = "linux-i686";
-      sha512 = "a458b430c0eadde10c6675826881f5f68c368c569443360c88f8321a2ac3b9f9ad5e7134454998d9107f9d6a4cfafbdf0d9c084c48fb034bed7c03b424779aab";
+      sha512 = "0a39c6bd8c8babe6590a22a36f2124646fdfa93a73b01ad3f2e7127e5f7c3bca97b450019488a3882c43e0a128ee3344127fb52e4179df963324790e57d3705a";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/es-AR/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/es-AR/firefox-75.0b1.tar.bz2";
       locale = "es-AR";
       arch = "linux-i686";
-      sha512 = "2716ed3fb3a010e7fb20598fd0bf9fcad0e523b8caed7bfd253a9edc4b8baa70889e9e180a9fc401ec1c4b8be47beb741a4b3f9a8f3d466b3ad68d599bd15412";
+      sha512 = "f25864787a32ce0e39f6ebfb0b5e7c478aeff16bdc6601dcfb5b35d4c442b08171743da643e97ecf85de53888e6cea201488174f64eb098a3f3b9ad67ff497b7";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/es-CL/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/es-CL/firefox-75.0b1.tar.bz2";
       locale = "es-CL";
       arch = "linux-i686";
-      sha512 = "38b74a5c344feb4091c6496bdcbec415791d32a5c67b806b59d7e57b445953683563c8f03031e5fff39751f9765af4b8585b0b27cc302dbad9cdd5e48c7a7bb0";
+      sha512 = "8e0a2ecb892f918a3bbbc124de46cbc2d85a9aaba957ad36e458ac6f1e70cbcbcc69a7fdad1c2f74b787bf6bbd1bf4143ffcf3ef94e2472e6172ba2cf05e5956";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/es-ES/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/es-ES/firefox-75.0b1.tar.bz2";
       locale = "es-ES";
       arch = "linux-i686";
-      sha512 = "6cf4a7e751096ce8a4b0d8ce1e719eb735ce9df9cfa9ad3e70b5ab4ef50448c4a731f318ddcf6dc97c3dfae01e534db11b1949e089f8e9ebc9a1e59c435c3362";
+      sha512 = "3e435b752df49c66eee9d549891d38e006a2bc81b1742b26f93d87fea43f50f1a5cd25ae8d3d4e105ef488932a07ca6adfd158984646d8639dec5ee061556d93";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/es-MX/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/es-MX/firefox-75.0b1.tar.bz2";
       locale = "es-MX";
       arch = "linux-i686";
-      sha512 = "ccd9457bedda745adf1856269f645c6eb8d1167d3aab447c5ac8eefa5b63e2bc7d2a68dc3ea1a63785346ceeb4ce688dfa2226bd51db7fe6fa64ca31a556b07c";
+      sha512 = "ffe49c632fd5cde96add628e7992bd2c08432138830c04c7aead7bb12cefb576893df64dda80ec29e235b57fe857b9e94549d895ca9f357e7978b4f7e8ddec5f";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/et/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/et/firefox-75.0b1.tar.bz2";
       locale = "et";
       arch = "linux-i686";
-      sha512 = "d9aabc5fe92149480dc6ca55194fa40f2087fcfab8eed952e4c961220fec10137336af34469873a00e77ba2ceb7ad478ffd1f2750f806389ca09fb86101163ef";
+      sha512 = "dfc88dff31125db805138e501da66dd70c503d038677712a89a19646adbbae648a339fa6f92603029f21b35240ca6739b98915deb6dcf8f5774c8fa2a4a85b3f";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/eu/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/eu/firefox-75.0b1.tar.bz2";
       locale = "eu";
       arch = "linux-i686";
-      sha512 = "afda261ba6863b8a5af7958f67216850c2bab21e50b545def300f9ccdc0e6c8d334e0087a5e740e74ef7ac5953b60f2eebd0fecd940968b3e72503ddfdca8a55";
+      sha512 = "7f06f7a8aa82d7ec93bf1aee19a254f5cce0b388ec211422f8b3d5b14e3fa84656d29d977a744c17ef6739ecea75231a9ecdf6ac807f78d1dcb039fc4aa93bc3";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/fa/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/fa/firefox-75.0b1.tar.bz2";
       locale = "fa";
       arch = "linux-i686";
-      sha512 = "d673b7a996c56af824dbcfecaf6440bc93c8e3db5a26ba9aba20bd2fe40f3fdbd24cb0a137076bee162bc6cdaa11939c698857bf7771641a8a9693874bf15c0b";
+      sha512 = "48db3c8cf688b0167cb3dbe073d085126fd1e7c6a3af87769e3cd8bc27a869a5df65c79da6bf91008d3b6d8159e6694fac1fccb717d0964f9555f3fff9b11383";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/ff/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/ff/firefox-75.0b1.tar.bz2";
       locale = "ff";
       arch = "linux-i686";
-      sha512 = "77bbb926467abc19caa37771907a5b1b4f4a4f8cb75179382d166e72da169c9cbb85a45f5b74f92d4b0728d71a5a1b33527e5da8c233c0ee74049977dcb5a15d";
+      sha512 = "41080b4f02b71bffbd0a248f613e9119781f2e6282716a41325d582187e018d5e5605e05a9aac7886d266c9df9844fad73d55769919b1e50381622862fc6010b";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/fi/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/fi/firefox-75.0b1.tar.bz2";
       locale = "fi";
       arch = "linux-i686";
-      sha512 = "aca3d2bce6820ee71ebe5b723cafd1c4ace8e6d239f6590f94d76c9a7964b598a7a75017dd59330e6b0164beea9110273e4873d53c02e875efceb0bedcd1fbc6";
+      sha512 = "3774475662b38cb23f2f94f19a6d615a05056e20a9d12316faf6613abbbf4cebac239d508c6c02d03721f7621da5ba975d0df717f50ba4e0519b867c797c9f55";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/fr/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/fr/firefox-75.0b1.tar.bz2";
       locale = "fr";
       arch = "linux-i686";
-      sha512 = "8deeec042e14f9133829b447cb37676669eb60daccfed4e383cc128f6339b1946fba5cae02ef47cefecd79b88c95af3b520fa02238f8835488d706f79d1ab7b1";
+      sha512 = "20e8b528b413b472ff8b88b03786acd1309a1590fbaecdd9913d6942fb50f9c9c0c05d41162547bc12e95c5193f9d63dee644a1e4264cdf1c42de35619f91999";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/fy-NL/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/fy-NL/firefox-75.0b1.tar.bz2";
       locale = "fy-NL";
       arch = "linux-i686";
-      sha512 = "19f8a9cd8bab697ff48e5852a0b00cab318263d720d3569b4395a99a2946047029d8deb1e4b9300f391dee0987fcd01267ac201d49f8e05fcb3715f257c0c0fa";
+      sha512 = "1d6bedf3a045c7d6286507dbe2bb4905e2f613e85bb7341bcfa82d4b65a9d2b376eb2f10a7e52c54cf325a224f07993db93fa6317285c3fb79ba3f64e05a2a11";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/ga-IE/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/ga-IE/firefox-75.0b1.tar.bz2";
       locale = "ga-IE";
       arch = "linux-i686";
-      sha512 = "a7ec3ced2c6a871ed1416789c56cdce017f081dc79774cd4583a7588726512b6649c6b1f5d678da44465673a2ccdf66a7b3be9c5db50fbc5df44d42a68ad6982";
+      sha512 = "2af8a72f510d2ef7523bc4c842fff4efe4ae6217bfe5653bee38ac9e905213d70e599c50ec0571c307fbbca5281e3d97ab75623c3d03dcf3c74b35df7d26ee71";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/gd/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/gd/firefox-75.0b1.tar.bz2";
       locale = "gd";
       arch = "linux-i686";
-      sha512 = "cd1a11a1a5a7975f40bf6e5cdf58022c623c8736dc7a4f5bff8d37fc48bb8036218111cdeed8e1b924e8b578bda5b9ef1d0a0fdedc0d26c81dba37b5a471c40c";
+      sha512 = "ea4f896ddfc85ef43c732650ae1aa2cf36c4993d7657abc92f642d21fb6260a45363eb935bdc5a8163f2d2b15e26fca56069784db878dc52dc1e4e94aa910227";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/gl/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/gl/firefox-75.0b1.tar.bz2";
       locale = "gl";
       arch = "linux-i686";
-      sha512 = "435a79c500792d864a8b0c5f47075d1a08bc055f811e649c4422feae250923159e527d23a0c8651e6d41965e94c958b9c5de7ef627f9d744c08abd3ebffa6603";
+      sha512 = "e3bbc81c1974268867e2858067df7c3b307dceef58d9ea6b9e36bdd5b093eb13bb0260a059924677c09ba28bac4560f1dc304d6f147fc62f2b75b5a8c92dbe2b";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/gn/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/gn/firefox-75.0b1.tar.bz2";
       locale = "gn";
       arch = "linux-i686";
-      sha512 = "a6bd766adb5dd0b01b7e2299d596acc85758f6f04799981dcb351285fcbfd9996cc4b9de20236ef04cfbcc5d3049d13e0c2e0bbead2c6cb3974479d35ad6e995";
+      sha512 = "123c7a9cf00ea841cd810e1a1b4668a0c9617847d8cbf69bfcfc8dfb39192be657f255b771aabd997ef851e4f328830681390307f408c5d410b3c5caa3fa77be";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/gu-IN/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/gu-IN/firefox-75.0b1.tar.bz2";
       locale = "gu-IN";
       arch = "linux-i686";
-      sha512 = "dedae590040b93f41be766bb0a7790a2c69f7b6ef68ea133c0f8321af43741497ad0e8db254abf1e9ce20cd2d741106a2049c5d94ee622c5babbd8888f3281a4";
+      sha512 = "8c87a765ea8bc86fc1a0da187ddf98da45da9417e682eaf5880d33f8fd99c0c22ed3cc382e4503d6faacdc8a276f43b46ef3aed50aac7d52009d7b0e9b81c49b";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/he/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/he/firefox-75.0b1.tar.bz2";
       locale = "he";
       arch = "linux-i686";
-      sha512 = "6dc3ab95e4177fabed159a9422faaba132b658a9f9b1aed0f71509c3abfe09e16f4d214b881f7dd3869e20da5ed420d89a92ad3eee9707649b88d119b3a97bc5";
+      sha512 = "13587d1a820865652c7aa1b9ac9b19d7e2e680f1adeb73ea833c103e225fe04e9909275c908d72307a4c6038e0cd403576fbf23549c6b04b8a91ac4925ea48f0";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/hi-IN/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/hi-IN/firefox-75.0b1.tar.bz2";
       locale = "hi-IN";
       arch = "linux-i686";
-      sha512 = "d21e16987d04fc50fe8bf01eae90c95446da678dd0a93317b9bf5390fba4d566b9ee1ec6e93ec700531557867088c7dedc841dbe3ffd2165cceaa979bf7cc922";
+      sha512 = "40bf7b236a8a4e14857a0ced518d53432dcc495b6ffd8484f8b35336b4ebdd8286ecc71bfbfa4b1d5dbc4ae7f2c0ae57828ea48551233e0b2082250c04ef7270";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/hr/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/hr/firefox-75.0b1.tar.bz2";
       locale = "hr";
       arch = "linux-i686";
-      sha512 = "00d798b301ecf5b7ad154b99328da7756505da212c474168404e7eb5dc49848e2304c8764b09034c3bb1cc203d286b13465b97f513de3407595d4dbd14721c98";
+      sha512 = "0d1fd64a2bb6f4652c3c9eb5694665d7c09130de319e0e336686e9fbf17497ed655ce55b3dddd088d11089070b9f8b849776187a73ba5d57316a4ddd92806672";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/hsb/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/hsb/firefox-75.0b1.tar.bz2";
       locale = "hsb";
       arch = "linux-i686";
-      sha512 = "39103b06f48311830cf8fb6a98cd35cba2b8c19fffce6a325abd5f4140ed4d4b1b4c1de4454f705c0440703359070ca62aec426c1ebfb295ad241923a2b71b18";
+      sha512 = "67cb475f5ee8b25e0f0214846a6b490815a8c75fc2e980df797cd877a67113cae755f036dde69c0c9c9dea20d500aa39b052fa6e5b21f5a03678f629eabc0e18";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/hu/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/hu/firefox-75.0b1.tar.bz2";
       locale = "hu";
       arch = "linux-i686";
-      sha512 = "340aee75a95dc6b28994a68813715d44a8a911037ec3b15d62b729fa992e74224b50f404673fbc5aa7d729262cfed27d6c1f723799343106a65e79b93af0b1aa";
+      sha512 = "6b8e380272b29ffc64878578dadc7084aabd0585454a07e0000f05bf1b2b22d34af434ea4c75fa061ea64e1f5467a9520fa0fec245112adb004ade2d31782a0b";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/hy-AM/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/hy-AM/firefox-75.0b1.tar.bz2";
       locale = "hy-AM";
       arch = "linux-i686";
-      sha512 = "18f9aef30198d141ea3aa8567f33bf51ad1f9072d8ef6311eeba801b2db4ef79ce03e2130e99fbad04db105e43cd569fe7d9133a530222f110eb8d2765959ae6";
+      sha512 = "bb088e8005f997c1838bacd506a4d5a8e3e7bc47f3bb56891157b7f8262828df62751cf17d580b9f70eb4f8906377b03a9d90d90e2758655c6b4ec93458a9fba";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/ia/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/ia/firefox-75.0b1.tar.bz2";
       locale = "ia";
       arch = "linux-i686";
-      sha512 = "78e0e8ec4f5ac4839f4114b57c07ca9476ca667017399d4b178aff6d543e1e4f8d117b9c80590c07aab2fc1268e6aa6c83c86c3be8d19e8345f50f4af594542e";
+      sha512 = "8a1912b1b5ae62c6d1b9bb376d057682d6caaf675a747b461ee4c3bf6c6a25bc328c59a8572b867515a2e56c4cdbd56245d48a614ed4ed9ec9aa5828ac375849";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/id/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/id/firefox-75.0b1.tar.bz2";
       locale = "id";
       arch = "linux-i686";
-      sha512 = "d9ae73bd8a955f0d2bdf966a543e195016d51bbd36de41c8fbdbffae87a883cb417085ddd60b810c8f7ab4ea22ba3aea6aa00468fd0914e879e8c0a28e822cad";
+      sha512 = "cb6cc5665e03ab1da37155837bf25f47ad7b3990a5ddecf0dd319800af419f206a2abd8a01053b1b6ce3eccbf6eb4fafd0d47a7f6147316305dfb417421e63f4";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/is/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/is/firefox-75.0b1.tar.bz2";
       locale = "is";
       arch = "linux-i686";
-      sha512 = "1c1479d1ae79b43f4fae07db12616e811aca4c8e0d80cbaac99d5d00be7c08e300600d0219b7851096fba560b9108376162f7325ff3d070876f106a15691bd13";
+      sha512 = "ea932177b8986f2efce562bfd0201998adc2abcb6bbbd198f885477e57127584b0e53f2216664c7551aad6a717925c6debf21089ef3c0db11c660bc21f533397";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/it/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/it/firefox-75.0b1.tar.bz2";
       locale = "it";
       arch = "linux-i686";
-      sha512 = "bed4223eb10d3ac95ac42e61de61d145d8746069f618ad89bf5e74810247c65a8b4e33157fe5e4685280a5d854f6a5818f03db2e180fee3ac7c24eb201fdecf1";
+      sha512 = "a8623dba46017044f6a422a0b8ad9ac4bd22e626d2d07f44e4a85489e3a35e217522283b13c2ae34e6941a6bc4933445b9298847917f9e8f9bb1eea5dd7203e8";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/ja/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/ja/firefox-75.0b1.tar.bz2";
       locale = "ja";
       arch = "linux-i686";
-      sha512 = "d534b5a1f68ce7b685c2a2766d35c03f8df6b63908ae5de565c4b6f2dd71858341c56cf9ec7b50094304de6420ddaa5b40a9512ec7384b1c20a16e39d0d4edc5";
+      sha512 = "e63065c14173ed66d8cbacfc2ce6bd7aaeee5e52b666dd64a8c6c5a5d7eed3393799590e26aa5859b2fb491a86149d88e3408876b06f17073c2309a3fe522443";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/ka/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/ka/firefox-75.0b1.tar.bz2";
       locale = "ka";
       arch = "linux-i686";
-      sha512 = "8012e1264148c8b6e4fb10f2c4f0a3a587399f70f20bf395f063d032a7eeccbe81eedd7a1bc39c90923794cc59b514409750af85062004b3a4affd8ff2fce805";
+      sha512 = "909bafaab6366c7164af836a477f3c0b56267e4265049d9efb8911e0d4988d1e9444ea8714593d68a5dd7f5e04cf2821702a7f15053afbebd516cdd6e85b9758";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/kab/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/kab/firefox-75.0b1.tar.bz2";
       locale = "kab";
       arch = "linux-i686";
-      sha512 = "ef73aced4a033eb498a34dd4817c826e182cf99e1291c372a15414e3ea4b08ba34e73f569ea59c3111a979390f50b6dc869117ab799bc0d4a52ff0dc97c065b1";
+      sha512 = "56f84905b3e167216217feef1a76033efb60888545fb374399dcaa9a4ce1fb827ba93f1ed6de2c09ed976632a3223610fd92562e1ff124349c5af40080220ebb";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/kk/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/kk/firefox-75.0b1.tar.bz2";
       locale = "kk";
       arch = "linux-i686";
-      sha512 = "c47e5a78bfc7ecf7b6943cd9e647ae35d9cc1428bc1e203c35a941af22a1e38cad7658c96a2700bb42a67303edff0b637b3d66a5dc617c2a0597a842c5c63c08";
+      sha512 = "e9442034309e192522dc235f19433f3086698d5d843c2fea89b9167b82588586510e7f25383724869813fccdf299e00b93d4834d6a900f3f79c8878626575100";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/km/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/km/firefox-75.0b1.tar.bz2";
       locale = "km";
       arch = "linux-i686";
-      sha512 = "05246ce033e500ceda789a0f55f47c1e91542f43352325f4c400c21bfc932e056150dfbc43412e0a3fd620d5523054f338dbb0fb07720628dc41cb74add951d9";
+      sha512 = "d1a4761f256281c26625ea9017a634a242ba5f14343badd8013e8f2476ab36fc460040ed53ef82d42ba92d3e3ba7163bd91225f2246e6bfcda3051b363a21ce8";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/kn/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/kn/firefox-75.0b1.tar.bz2";
       locale = "kn";
       arch = "linux-i686";
-      sha512 = "f8f410008e3d0e8f6b737fd1515c8b4b20ab9027e8f2470c7c6369b15731be7648fe25f02e2be56108e7cf59498d43b52325afb0704d9d602aafe2dd6410ea4e";
+      sha512 = "555a84f2741c4f0c502fdca13180c05a792153325ba661268910dadaa95bc7d83fd37f956751dd85d39b6ff34eb0e7ad312e42bd0c5bb2cbafa8009c343d5ba2";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/ko/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/ko/firefox-75.0b1.tar.bz2";
       locale = "ko";
       arch = "linux-i686";
-      sha512 = "c0a655728387d28a35a2b79da64c3b9462cae4c9328b3d0b5b5f2e98a5765c24cf566f2b8dbfcbd1235aff10c236cebf528d97e52af49a69fc3aac3a52fe9bf2";
+      sha512 = "f6053244533b3e41826d3747a8b21e224e00e4c9acf4fce274bb96183b9b21bf7b57b5b08ace955d4deeb6985ad4060917ee3c2aeb70e77e8831762c7d9eb664";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/lij/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/lij/firefox-75.0b1.tar.bz2";
       locale = "lij";
       arch = "linux-i686";
-      sha512 = "45a20ee065be1167d3a47977b7e5d67e87d7d4798b5b48ef5fe88dc1eac0c749d74279bc9e5784cfb5205a8ccd1511bf1687865dd66bd7454a76867586fea2ea";
+      sha512 = "7c613dbca4fce54c5cfbed6f4e888d9a1e445fd9ec099ac1f3468c94fc3542b014f5cc6db3a56b943a9104d4f48ecfa7133c2c56a7596bb09feebc20d1501847";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/lt/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/lt/firefox-75.0b1.tar.bz2";
       locale = "lt";
       arch = "linux-i686";
-      sha512 = "0a69f8c9c355c02e6925e08c871642a64d5388bbb85bcee28e8ba15ad653ab573e79002d698c61e4f1f894625067fef69df23e0fac0cfb352160443d0ed87b04";
+      sha512 = "9036313eae5f2f3b1e707c6c929b34804bba5f346e4b838fa4763c37258955782717365764c03941da4f9b642e84901738a27dc25a1de48f3abd395a59239658";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/lv/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/lv/firefox-75.0b1.tar.bz2";
       locale = "lv";
       arch = "linux-i686";
-      sha512 = "aeddf6dc707691bfedd86b1e4bc8ffcfb1dec59d893b57c6c98b208d8531574140e67971c6b4a8c5f215b7be12530ea0504fdbbe82fe4cb73d3599dfb813da0f";
+      sha512 = "56c90ceed88238994fb312ecaf21c76f3d07f09afd3b47fd5709b57928277db3d16dd32ea326e32b158aaa470adaae54fdb811e81e8aa18b205069455ba8f23d";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/mk/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/mk/firefox-75.0b1.tar.bz2";
       locale = "mk";
       arch = "linux-i686";
-      sha512 = "0f2702e5a06567c01cbf5dea8871624175e6b8ff0dff76db3a7ad4a27f3f907080ded316a8b63b0ae7501fd1d157d466ed9d5e58c6c6e8b24d68953c900ae4d0";
+      sha512 = "3d4eb8788f7de86efaa8a01baf2ec3b8811f099178523e1fe9b13c86df03f962b38ba26a930adeb10e41a97b108db0540190ccedbc46b2fcdf6c40eb0b1175c1";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/mr/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/mr/firefox-75.0b1.tar.bz2";
       locale = "mr";
       arch = "linux-i686";
-      sha512 = "49f576d483362bbac747fcc8987b0f45f2668a4e6d74941d9543729fa543f2abb5f56062720f84ac99216814629bfdbf1a9495bcd6c81aaaebbb70a42e663755";
+      sha512 = "622415367b867578fad8b57e1102e18aeddfd6ef7ec75d3e53f6927fa9bc69dcdecb2798e3d4ae317672a0b58950de1329f1e8dd0402d4f16b2bef742a685a44";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/ms/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/ms/firefox-75.0b1.tar.bz2";
       locale = "ms";
       arch = "linux-i686";
-      sha512 = "e7c5b8bcceb7e224afce45adc80a18e32cafb06fcee1a032a71241ae4f25f5d6b9977c999a3d5aa8b334d48366966e4d58a8c3d8c8586239cf4346b480a5c470";
+      sha512 = "194af2affea3bd90186f9a69407bd467efc5afac0d495b3ee1f19392e2a2150f49732b8c389ae7f65d933bab2d8eb2f0858967d7a048f8647946b082cf95a842";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/my/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/my/firefox-75.0b1.tar.bz2";
       locale = "my";
       arch = "linux-i686";
-      sha512 = "187ef66f262432a1d96b603a1d14b9f00ee878db209f924cf7503dbfeb0fa0a90d2aa9b44e97d30786ec8f5ff2ac246e7fefdc579a197e098ea7b5fffce206ce";
+      sha512 = "92bec47997cc31475fabaedd4199a09c753cc6cbc419167027c035edf6c79b53755b43f984d3572ef4c8347dbe92d50efcf80b67926c0ca1c1c26e70ba7d8634";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/nb-NO/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/nb-NO/firefox-75.0b1.tar.bz2";
       locale = "nb-NO";
       arch = "linux-i686";
-      sha512 = "ec803c495b16cfabd5297732db9a20b930844695e56b1ab58415346b0487f7acfe5455b343dcdb5428bd7358e0c474a4fe0c0bdb732dae791e4b37e937e2a98d";
+      sha512 = "ac403ed89ef93d416d4a97c06a6a34dd0e9000f22740574664ad87b350510577b588b4f33b6a24e1e646da5d563c09ce70e6a25cabd5a6aae398c875d3e02fff";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/ne-NP/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/ne-NP/firefox-75.0b1.tar.bz2";
       locale = "ne-NP";
       arch = "linux-i686";
-      sha512 = "dc030e0a3fb1062d1abe2efd61636a3f485eae139943b178b5561acfcbee35c9c3b10f997b820099127d8f68d3fe156ee88b6d870c83834d06eabd52a167b74d";
+      sha512 = "d16951b79c23751b0910404e5d14e1eb9a721282d1144e62d3739dbf0e9bf5acf52dae474c20bba6895dc709ee4b223d6713ebf22f222a197776b56c1aafaef4";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/nl/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/nl/firefox-75.0b1.tar.bz2";
       locale = "nl";
       arch = "linux-i686";
-      sha512 = "6dd17415521a7c075facacab4724f4583459584bec087ac5f1458928eabe87e93cec5f325351b04db69a7ba532c6a2928aa617c3bf54e768618dd018437b1cdd";
+      sha512 = "727dd6459a440720cd8d6e79d492391f2d7e533ec394432c69f18867f7dab9b9843dbb0ab9ce8b6e336c6f82bdddf75c8a9e329fbb8f9c26bda0fb44b42d6fc4";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/nn-NO/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/nn-NO/firefox-75.0b1.tar.bz2";
       locale = "nn-NO";
       arch = "linux-i686";
-      sha512 = "b0b4b4f7da6e759a141226117111cc560604949dd9e21e0eaed0222631c19e546699ed8912e6d00f7ba27cc96eb49c68281125768cd88f03d040b376616beafe";
+      sha512 = "28a02d50927405ee715df2fd0a876efbfb34c51dcca3b30cefba020efdd4a0eaec45259c4f768ad064f2d7a8ac258acd65cd0b3700107579199a3a2376f07e5f";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/oc/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/oc/firefox-75.0b1.tar.bz2";
       locale = "oc";
       arch = "linux-i686";
-      sha512 = "3bfb6673312ea84315650b2330d04953436951dc3eeacfcd43c8d02fc92dafb7f2420aaee6c8ca031fd7cafbdf76845dc970b0acf27ade30d7ad2707f7d143d9";
+      sha512 = "31f3b8e6364c7b09278b4ac995ac278f798bb85e2d004e0c679d0c6ba1c40f1b5c14ed8c9b7d0a8aa376886d34bdfbe8a2c34a932bf8f4286a7631709397ba10";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/pa-IN/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/pa-IN/firefox-75.0b1.tar.bz2";
       locale = "pa-IN";
       arch = "linux-i686";
-      sha512 = "2e76f666064cd40f5ce98dc74d088f1ec53d9586ebf56ec067285d813a97135b2baf1ec251a2c943145a81f1ddb41fe9a7a9ed5d88cbc589b8371f049e4863d0";
+      sha512 = "23f9fad994b06317c76846cf2e186f03f5562ed327fda3b7b9b1fa4b4be4d718cf14ea72255ae500c87e291948f6622b1351ea369cfa9e4127b33bb84233fc2d";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/pl/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/pl/firefox-75.0b1.tar.bz2";
       locale = "pl";
       arch = "linux-i686";
-      sha512 = "213b60317d23c953e65be71eec1e657c7a15ca9e762acd527f7d5fdf2f24ee246557f865481d906823f46d910326541c03503752f232d95d32fd1cdf2cbda75e";
+      sha512 = "5c010a58c5a4f769ddd0909ea0667a77826399496d9f026715212996145152d7501d46ca80f974712c2bb17121cf6d95ecbfab3db43afd26a463b649580762e4";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/pt-BR/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/pt-BR/firefox-75.0b1.tar.bz2";
       locale = "pt-BR";
       arch = "linux-i686";
-      sha512 = "2bae8efba34553f19d719b3e51729612e02bfa99a576961ce7ec3de5a5533874ae00f9b756ba7ff9a8c5dd12841be7a5fcc445cca34e9df99e973b6980024648";
+      sha512 = "24a87bcf61b6d6e8c128b8079d03c6d6da5c4fbffb3b10a9810bdaab8dc262ae67a1c64951162bd95457b9381d49dacad21f88c608bd41797e0c8cd0911dd5c9";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/pt-PT/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/pt-PT/firefox-75.0b1.tar.bz2";
       locale = "pt-PT";
       arch = "linux-i686";
-      sha512 = "c960704a3dd8ab3cc9a6d55a1df0b2728c53517b96367bd89b96d427ed90018db85fa33afddf41651d6c644a6da57286b53a2eb4236b91388e661bf31342f8df";
+      sha512 = "9d9d99fbc437f8fe2066c7eb84ccc15d03051cba7b8501f5ca2cf844f7c3a5e59dc446d1b410c5c4e9324c406f8dee3062e4c416cb9870f3a746c03baebc9d18";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/rm/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/rm/firefox-75.0b1.tar.bz2";
       locale = "rm";
       arch = "linux-i686";
-      sha512 = "b52eb4a4b8455b3c5ffea99e872620bf8b03a28d7119dc0c5f7964e585178e5ce7959fa16250b5f6c2a03d9ab701e65bf49b12581bbfb0a8550ea590b8853580";
+      sha512 = "1a5b97611137ad092cc1a0b0361c80b30b7961eb005966bec42f6779ef2046c74ad7fc2e004515a3a69144b3aa1d76c7043842b791582d85c24279bcecd6bf25";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/ro/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/ro/firefox-75.0b1.tar.bz2";
       locale = "ro";
       arch = "linux-i686";
-      sha512 = "64ba3b489ddf8a2d7bdda14ea43a67f287cdd2cb53938aaa1b5a0d95690c95715a6c2d3395a8ac5966e61293d8357931f7316d66088b034e48ced59431215f14";
+      sha512 = "f312d2e55c82044ac3a8d98fa41487c2739e00c3d3da18fff6051746b2aaa978b707bf3033900cef7b14b8220eb92e0fd0d271140a4024552f9fa8008da2013f";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/ru/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/ru/firefox-75.0b1.tar.bz2";
       locale = "ru";
       arch = "linux-i686";
-      sha512 = "5d20bf3a5d09c3ae6848e7060660b2a771213bd4a7400fe3b3398a48c41b53fc0569b42b374e4e538015d5a886da3a4b690f06979edf0bda302a8caffca52e1e";
+      sha512 = "2c6f44862d6fb278d516901b1f767efbe8db499e294e71e7e69fb528ea5967fbcebcd879d5a63f5e6799da55a0c8ca7949a0db68ba4ecc5527a1a626da06e584";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/si/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/si/firefox-75.0b1.tar.bz2";
       locale = "si";
       arch = "linux-i686";
-      sha512 = "58262fcce9722efd5fbc9150196858ba49963fb0818da92cef27849211b623e6b7773c6d9f3b48473b04925af3b9943a5ce07331767e7cc94ee500a58d4e1d55";
+      sha512 = "a812b21fcf555313ae07a20c0eec8a259a46837eb3d4ed4889c0148419233f2317dba39e7d783a78fec67ece5c35dee69a78b53b365f8bcc5e00efa2d23cbe34";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/sk/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/sk/firefox-75.0b1.tar.bz2";
       locale = "sk";
       arch = "linux-i686";
-      sha512 = "cb3a67927db3be4d09c13a6a8f320e45d14ce6d85e202a6a498fca70859d2955010eba0aee30475bd038376e02bdd1d1ac820c0176a680beb7ede5fd001df3a1";
+      sha512 = "2e1d96c263b0cc5b0f53b67c56ff34ee68c8818591523e6ea05b0dbbe2038526aa44c71c08e0d9446b8162d02bfe66dd166177824a7e7e3514416ec38e82cacb";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/sl/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/sl/firefox-75.0b1.tar.bz2";
       locale = "sl";
       arch = "linux-i686";
-      sha512 = "863549f8767ff7765ac18aaa19f899e1bda43580baf5e447b7d3497e72b60187154d10ad8875fbf276449d9342caba1f77452f060324911c29d33402e9df67ee";
+      sha512 = "b04388b722e2c532e3168f554e6653819280c03cf64d50a3685b3a79de23cb6a2401380e38cafc4fbfd308d1cd7fc2ec9029a215bf575653f0d7d6ebe16e6bfc";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/son/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/son/firefox-75.0b1.tar.bz2";
       locale = "son";
       arch = "linux-i686";
-      sha512 = "6d6bdc49e3c37424633b6699909d3e47a6f6e753aa227a398b0285d006840131414f112b31707acc9fbb2ff0f662608c5d0e14f79984c92523d4bfdec6ff7f2a";
+      sha512 = "67a8f6467d73378bf2c0f8db06a460cbbe540554d4286b2a6e006e3a274b5970b7d8fdfd5b972fec23ce6271afa67f9a7f9a745af55e7db40a67fdd6599842a9";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/sq/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/sq/firefox-75.0b1.tar.bz2";
       locale = "sq";
       arch = "linux-i686";
-      sha512 = "508a871e2d773d43a36151cf6c9ef7c6ccced592f7275b25d49f5a40b9079a57aaf0e471c9ddf4995e8c943afa386bd2574a4b94118ebf9bfc1c0013dcf11f97";
+      sha512 = "1961c375ded1f3019e8153f23c1eaf942b6d10b09b6b0ac6f1ce36b855fea9783993744c0537fa8e5554acf18cb9f9689a61fe4dbdc9dabefa5954cdbe38093a";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/sr/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/sr/firefox-75.0b1.tar.bz2";
       locale = "sr";
       arch = "linux-i686";
-      sha512 = "21259569b97accc63dc9f97637396aa18f1e7bf3848e3cbf22eeacd6030c336ebdc6260efe3f668aaf804654da1d9bf80b47001b365c07eed9986f7dc222945d";
+      sha512 = "c78ab62bf1c25fd8f9c7dae4c1baa49cc5b2b1f25b692d346ee7ed98470f0160da1d28171d0d188986b43d994c5e81fd996c44a64601bb8d6a6b61789f975f1f";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/sv-SE/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/sv-SE/firefox-75.0b1.tar.bz2";
       locale = "sv-SE";
       arch = "linux-i686";
-      sha512 = "79a0e153738128841cc59bba9bf03d312bbc5ebf672976fe2840a9bb1847c39937d36e1cad16b49ccf5c29742d71e4eb07df5f813923a35265df8ed5a5076e33";
+      sha512 = "af34d895c1d8d092c1e7e0a10ae6c1305d7510e0adb7a0401eeca22953c4936e54df7704ed30d77bac303f25b5fdeaa9af6c4a7646d99aa444d3a0cd3733e740";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/ta/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/ta/firefox-75.0b1.tar.bz2";
       locale = "ta";
       arch = "linux-i686";
-      sha512 = "06d4d65e5ecf0a3204ea02f5962a8e062205de3fc3959cc9b72e43465813f69d48656ca70ff460bc65503e6da5fd03ec9919cbbbb00f01447c56bc7e678cd3df";
+      sha512 = "703dc3ee5783c2b8982442ebe6d52dc280d89e25025605a1dca2d1458dd41f9520271b60534ddb72ab4fc64cb7c2d37aba2b04db1329038ead063c2627d78b5c";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/te/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/te/firefox-75.0b1.tar.bz2";
       locale = "te";
       arch = "linux-i686";
-      sha512 = "085d28a33d2d01bdb41bb11f116128a736181dd4db287f12f9757723b410c9dac6fe8123692ff34044629526375910d70457bae0e594147322cf0226b8251224";
+      sha512 = "8c0c1de0f40d8fec8f1db47e29cc534e3daed62efbfe0c661958d6f4d1bca767beff9a3d341edd26a8aff39e735cfb2baf34c83917a78e1871098a1db171e803";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/th/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/th/firefox-75.0b1.tar.bz2";
       locale = "th";
       arch = "linux-i686";
-      sha512 = "f9d894318e03bb4510d13a49dfb3681c832479736eb780aa82be9703b2c3cad52392a7ee8228f201faeb8c09d5b1bb0652c674127b31e5c1d282529e7f7ba44b";
+      sha512 = "cc9760f85b0d0d0b1bdc9f9016c06ddc82dbed56344cfc272bf832b7fbbfd55d3a909caab3c983cf6f8d7c0395650552713f4a679cb5c94c77a3d3bfd9e1beb4";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/tl/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/tl/firefox-75.0b1.tar.bz2";
       locale = "tl";
       arch = "linux-i686";
-      sha512 = "38e61a5f885d2e05ad439261a615dfabbe57e872aebd1ba6cf6246e693d0c0f510d20a6d2b58f00c556088c6ba532c59c3cba1ce53dc57cd0d53835a5182d5d9";
+      sha512 = "c8741fedeefa0d147ab0929b91fc93b0201b42466b933e50e92fdc94d601b2676f60502da5ed5c44a01d7ab7b3dc2520b0d1818ef18836d2e67771d8d31d708b";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/tr/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/tr/firefox-75.0b1.tar.bz2";
       locale = "tr";
       arch = "linux-i686";
-      sha512 = "d9ab38fa34f7a2fc9c699c909882cb3607ada476fefc9734fe18d4d310337ab67ac190b0da0ab9d946de41ba966e35c91c01c63c1479d18c3fe72eeb71e6f857";
+      sha512 = "001d5e6524ac8642028cfcb700ba2595e2c3a79971343b8cef71887c1857a8193e4ba28986327502ff8d40f09eb60be54f10213b4ef1503f0a6523df62eec2dd";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/trs/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/trs/firefox-75.0b1.tar.bz2";
       locale = "trs";
       arch = "linux-i686";
-      sha512 = "ac30f11fc3612de68d886111874e88bc6b766a4eaacd5d9ee10fabe3e4380b742d28e146e60e3edd14e67f9caf8507a2ef925e92a3f85b8cfa90d7fd5188f278";
+      sha512 = "90d1e934fe0f78b88c7b545b6af13ebc1f1e7f0e71445fcfb9b578c430e771c4b85fc82a284345d7c15a2d196df9da949863b4a2b2da2073b56812755146907e";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/uk/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/uk/firefox-75.0b1.tar.bz2";
       locale = "uk";
       arch = "linux-i686";
-      sha512 = "b067f86625c1af9d29b8521089fe1fc299982abcd908a8cc480b981f58d68ae115fad90a7f563c1dfb38ed3637b49f88c4ea8e419c905c750b6ae02ae0a4f63d";
+      sha512 = "b5465af213178830db71b2d4af4b3dad54c9c62b17ffbb7fb7e4e0b6e03c3f357e66e481451882147963606b2ca699a19e7732ee45c52bff2881207a8ab3cd07";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/ur/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/ur/firefox-75.0b1.tar.bz2";
       locale = "ur";
       arch = "linux-i686";
-      sha512 = "1f046188248d1ace36ab9472479f625ebec721156fd66f9a5e118e5580c8405f155694fefd018f5ce507cfa795aeaadaa52aaa4eefe615e1164a5b4d7545fe41";
+      sha512 = "25b6ed7f9664aa1e1a23f7fff0e463d3bf4f509713aa4919b82f22db0728098e1eab0f0f7c6b19a11edbf935ef7bc74126ba8509579ee7f5a83222f0491e8b33";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/uz/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/uz/firefox-75.0b1.tar.bz2";
       locale = "uz";
       arch = "linux-i686";
-      sha512 = "222b6cd52d141912f77e7b2678f0a335638577b48aec26c9fd6f1fc2e6bdfa0ce983475cb20317fc96093d880805c03414b663a8e3da10c09cefd9a024ad9a74";
+      sha512 = "2d0be3fd80c50eff89d7758b79fc3e6de89bb1fe6dd1757183fb9b5ca4ae14c895527844fa21022c5185b0b7232a64e2fc24283f8962a9446f44bfdd5bacf2de";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/vi/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/vi/firefox-75.0b1.tar.bz2";
       locale = "vi";
       arch = "linux-i686";
-      sha512 = "96bc6dc4f81016466f05d3298a400cb80280be16bcb32e359f83987762ec83793fcb53d5495774d2b1c67b0cfbeeb7955ae11c7939152b0af5ea968f6bf3d54e";
+      sha512 = "5b7f2b4cea7b100f7fa9ce4ce5336f669a1c9fd06d60133fbf311e6c1e68fdd7c5a2e6d0d99f480fc58ce55b7c03aa7571ec3ec172bb7d343bdcad83f0076a64";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/xh/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/xh/firefox-75.0b1.tar.bz2";
       locale = "xh";
       arch = "linux-i686";
-      sha512 = "299f4ebb30154d6cfb7dd1ed1116572c125c41e90928c044c1ebdcb6e16a0877b7ebcdc526e7b986320b6ef435455b3551fc1e1ebe3b4e64332dfb895dd06af2";
+      sha512 = "8a9d622868de7470e5244d4bf79b5dd67738de699fd5535d67553ab31089075353864f716f043b680028ee5898049778f6bd68c41d81029682d1f5d76dc7e095";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/zh-CN/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/zh-CN/firefox-75.0b1.tar.bz2";
       locale = "zh-CN";
       arch = "linux-i686";
-      sha512 = "28c00cab128842df4e492af97cee87e16a95929838d2ed5d1dbcd5056364ee39fb20cbbc0763c9ea55f23f3bac3332e088538c03606618923281de0c0cc18a59";
+      sha512 = "69126003432a678cf935c26954a72bd28897f796eacfedd468c258aee55ce17f78ac1e03e26ab1e0248dbcec0fb8620431853375ad51f91844293cf732eedc59";
     }
-    { url = "http://archive.mozilla.org/pub/devedition/releases/73.0b1/linux-i686/zh-TW/firefox-73.0b1.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/devedition/releases/75.0b1/linux-i686/zh-TW/firefox-75.0b1.tar.bz2";
       locale = "zh-TW";
       arch = "linux-i686";
-      sha512 = "8db9e3ff1b890d92a7fe5dbaf13ae0c12f2ebc0a34374c3c8e697e39c744704241ec85a6067035207959a705b41109661ee8365271aa01063913a1cd45901613";
+      sha512 = "5f72accbb202e19312f0f9c35da87f4e7b844a02dfb1a157f13d8df6fcb59a3ecb717a88726279ff9fad30b4914d8795738eb0953f5fdb19f032a732ed16d70b";
     }
     ];
 }
