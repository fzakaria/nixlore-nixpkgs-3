From: "Bernardo Meurer" <meurerbernardo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] firefox-beta-bin: 76.0b8 -> 77.0b4
Date: Tue, 12 May 2020 05:12:04 +0000
Message-ID: <87645.patch.8a80753d5bcd@nixpkgs.nixlore.dev>
In-Reply-To: <87645@nixpkgs.nixlore.dev>
References: <87645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87645/commits/8a80753d5bcdb1ad1bf3fdaf623e8b0c6d398795
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../browsers/firefox-bin/beta_sources.nix     | 770 +++++++++---------
 1 file changed, 385 insertions(+), 385 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox-bin/beta_sources.nix b/pkgs/applications/networking/browsers/firefox-bin/beta_sources.nix
index a0a0b7003be9..ea29b65a97b9 100644
--- a/pkgs/applications/networking/browsers/firefox-bin/beta_sources.nix
+++ b/pkgs/applications/networking/browsers/firefox-bin/beta_sources.nix
@@ -1,965 +1,965 @@
 {
-  version = "76.0b8";
+  version = "77.0b4";
   sources = [
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/ach/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/ach/firefox-77.0b4.tar.bz2";
       locale = "ach";
       arch = "linux-x86_64";
-      sha512 = "f4b15745610d97f3919b644ed47b515eadfeb654eb81c5a890a2d225f1223f2f554612a5df14c4514f0f835b25f44649a923d09fdd199db4b052384075df89ad";
+      sha512 = "06501efb2db804a1fa584149ef80de6584e634d60bdfa71f37882158ea1e3285e9880e8af269a4fb57cbbb7a326263d5ff64b9eb53a492b6ce493708cf12c576";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/af/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/af/firefox-77.0b4.tar.bz2";
       locale = "af";
       arch = "linux-x86_64";
-      sha512 = "a39343493647a46579ea6f37e5da14ed59ab5ef91a4e47b9b7f43cd3f469110b9544ef660b214b7a5f3df6373a9f6bf9b55656586a96a7f2991b4fb9a66abe42";
+      sha512 = "680bf3d96248e60f7541c0a416100f58c8dfe31cd5ead72e872045f200455bfc6ae9555f35ca6d0c1374f8f02c464c411e61539561b99a46f7ad72cf721c01b8";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/an/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/an/firefox-77.0b4.tar.bz2";
       locale = "an";
       arch = "linux-x86_64";
-      sha512 = "ff0655c7fb043f01c8c4cbde006a7835a6f0271133a9dd07b90b3e0bf369233f9dc0ed0caf38421ea9b1870f1daaa598508865a239f5f2391eccfa6c0341c94e";
+      sha512 = "86347dff7723f72429a818ede7099f6f31d91edc200d0e6f22cc4deff1c6c03559d4e87d301cfa77469307bacc2a682949faee34095302f1119089d2165c0a02";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/ar/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/ar/firefox-77.0b4.tar.bz2";
       locale = "ar";
       arch = "linux-x86_64";
-      sha512 = "b89d38b6a44ebe00806cf7b16a29264c324d6afecf4d83e20ae4b35c502b13ee04a052a879d1c68e084e99ebd9850a9b597b6d4ea19350e0005c8d006d5cfbc3";
+      sha512 = "29eaa6e1e728e16781caa5e3dedea52d8899a26c35429ad9bab265454bb49b70e6fe2e8e86063e554fa4889f49c5cb4390ca82986b851dd5b4f7eb2088b916cf";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/ast/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/ast/firefox-77.0b4.tar.bz2";
       locale = "ast";
       arch = "linux-x86_64";
-      sha512 = "34a6db5926e8bc90e47e8ed8c413e3c47fe35d119aa3c2315c01b0ea38a04a8acb44551e689b798dc030902b9d3dba3f62971b2d927ed4cdc0f965657a189af6";
+      sha512 = "aec9c22e84708d95f40e36dd566f89868b05b3fa2ece5213d700b488878813e33649fcb4057cec73a58c7786ec8cce0b5a41daaadeb0f37449427790c52742e8";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/az/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/az/firefox-77.0b4.tar.bz2";
       locale = "az";
       arch = "linux-x86_64";
-      sha512 = "3a1bd479e251ad695dd397d019b3f492915f8051984ba399fd93035455070eb9a2b05bc43d87506e671ff80c4b2e4f17808f37e959d94dcb6a3067f8761f617f";
+      sha512 = "bc1358243ed92aca408afb972d25186083b1f1b75f1edde65fd5da47ef47a5e299503cae2e0c6310a781dc4a6e6d86bfbe9d96b7cc7ff35eda0e8bf81be881aa";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/be/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/be/firefox-77.0b4.tar.bz2";
       locale = "be";
       arch = "linux-x86_64";
-      sha512 = "0c53c0abf67079d254b5da7c3d7edee506678bc3be55d24b61865e18f8e81b9e26f8ec98d08e7e8aacfb47a231460cafa52e065a4d216cadfaae70ae0a9202f5";
+      sha512 = "f4990f8c30cb85fec211a886a12de2fe14fcfc064b849a06bbca21931c2ea497507124a2cdf97d816fa79ff973e1c18587054d54d0d32fe944575d8ed317e08f";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/bg/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/bg/firefox-77.0b4.tar.bz2";
       locale = "bg";
       arch = "linux-x86_64";
-      sha512 = "b608676213c5ce9cae42d18af0f6a836586d990d58042ac8bdd0112590f3aed30abd4272d4581a0cbb633043b4f0cadca7a90ac40777e5fdb7afe807fff1c2ac";
+      sha512 = "2212e3f5774a5426e6a747b3adafbbaf75dabaa4bca91914510235a8692d09c3d4df20bcc5c34e26d72152bc5e631ea7c19ea62a39e6c737f5555e167b59c3cd";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/bn/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/bn/firefox-77.0b4.tar.bz2";
       locale = "bn";
       arch = "linux-x86_64";
-      sha512 = "44fc7a158689424b3c781812e46b38efefae4f49098bce533c1abfcf9cae78a6be2369fe21f6be12c96fd85afab875b8a6f77af399348f82a1cce3ad4b0279f0";
+      sha512 = "53095fba9a330240e712812157b89465edd81f1bbfdbd2d2e803c11963e226d0ac685a53591157e42a29bbfd7d431ccf01e3db32314d646c282527d026c19509";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/br/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/br/firefox-77.0b4.tar.bz2";
       locale = "br";
       arch = "linux-x86_64";
-      sha512 = "f9f3bc634fe7c21e1cf9800f8875979e9f77764f71861926b67e9addd604e88b22f90cf31da5dc93b3ebb2dfac8c04ad423b9b21416732c9000e9747ab588a11";
+      sha512 = "a973961b8366744688aca45455e787650cab21993a6ef9c65801b4d7042aaef3e4ca9b49d5176f4521e838efb948602eb174d926e34a806166e1581658edcd3a";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/bs/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/bs/firefox-77.0b4.tar.bz2";
       locale = "bs";
       arch = "linux-x86_64";
-      sha512 = "3558b3eb7da562ba50f1273ae461f753a95d42eca3714eb1e044bbca3e63de16ce1f040f5b34709c8a0e86fc59ac6c9d65f1dccf3a0fdc30e96c0f7490867d7d";
+      sha512 = "91138267b5c633b27bc8dd0af087580c9d28f9474a08cd8c38a65d7e1039fbba37c22d449b34b1117f7fc7e28a06c3be3e0c3df633316f66544668e9c40c9d44";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/ca-valencia/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/ca-valencia/firefox-77.0b4.tar.bz2";
       locale = "ca-valencia";
       arch = "linux-x86_64";
-      sha512 = "b79f0e814ce7df9de0f2a488a3a798ce9a33c840c7a39efc6a749a07e568ba881bd2e42b4a49fbe7ccee0ddbb3e7768382181ce16379a6b24551ad555685a792";
+      sha512 = "c02f934c9d1a66ad52d9f20c18321a7c96938aaafb38dc488e87397a780c884db69d69d62132c48e21dae1cba23d570ead070055700265a03f0e0212bec2d486";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/ca/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/ca/firefox-77.0b4.tar.bz2";
       locale = "ca";
       arch = "linux-x86_64";
-      sha512 = "69a6c978b4c896091f6118b55783988fc505c819d74cd455ec6274d54fb6994a012f41d09d9b574be90bc10e47b8d186b8021421d86d05db6945ecda1e51d127";
+      sha512 = "0eeea98a64d3956c8759c7968d15f49996b7515a1706c655c0f857c0b95babde55ca5310d44157f17829270d80e2706e4e3ee0ee5f30ee18c0fbefa4ec91dd62";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/cak/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/cak/firefox-77.0b4.tar.bz2";
       locale = "cak";
       arch = "linux-x86_64";
-      sha512 = "8253f68114e9bb035edb0d718439f0d28f04e6afa7ea33d1001a1457723c4cbcd17362c0b517a23ca78a53ad2dfc847be396e28beb3a302f2380a6dad5eedee5";
+      sha512 = "0955f01d77ace505cd79b7e6a6c657f5b23dd88597b86a1091feccde18b0501510afa6ef54ae04c99567ce957a3fabbbe602e75a13d014aa72f4df29a62e8959";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/cs/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/cs/firefox-77.0b4.tar.bz2";
       locale = "cs";
       arch = "linux-x86_64";
-      sha512 = "1413cbd3345770ce7597ef139242b72fcc9b7c53bca4b7cbfa707f00bc3d2778305f617047ba24fa22f808c0168524166a6fe7cc7db6ea0c5cd30b609e80d404";
+      sha512 = "749f5209a2166b2b2447b2bc8bc4da69e7fcbca4cd562bad3126e65aa0d03870a335a878a851aa2ddbeeafbbcc7654a9a8aeb429be56364563a8a9ef38c227ec";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/cy/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/cy/firefox-77.0b4.tar.bz2";
       locale = "cy";
       arch = "linux-x86_64";
-      sha512 = "1628a73872c268d4aa8ac78bffe6ab49341735c6abd5c8f805c86129ca0fcf5d03251e962fcd4c9ecdda6af125b8d4f9d095e42b2ff5c185267cd41f3090acd0";
+      sha512 = "c04fecb70c28b3c3ef73a7a1a77094b8ea493efcd97e4f38880e1c14ad26d841bd74e0d60800f8155659b2a5aa9f13272ebfc43d4e0cd59882080beec80e9b45";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/da/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/da/firefox-77.0b4.tar.bz2";
       locale = "da";
       arch = "linux-x86_64";
-      sha512 = "f51f300911731acd439068bcbbab712ce4920345b481b8db80b3f6ca1c1cf18fd201a9e639abc78db97933d4872c7241324591a9c045bc1c6d71898e2a2fca93";
+      sha512 = "ff0a8cc4f26ffde9cf707a709dfea929201f4a20667829e3f02938cf169d2de083f2507a8c58bcc0cf43d04c392d3c258cb7641f4df5df58fc239684f1f96f31";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/de/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/de/firefox-77.0b4.tar.bz2";
       locale = "de";
       arch = "linux-x86_64";
-      sha512 = "196ce93a18112d7e0df8a8c1e444d503d3b0a2d11e70907963197760c2127c4f827ae9a0eb79fa7745190c92be10c7828a42414d33ec9ccea1f0b7194ffcc325";
+      sha512 = "1260f8dd00c6d6209c1d76c4ef0c8010b8b87b5e351cf7e21b5aa8f703c6f36df61c11dce2a05fae0bcd6f4517c61dbbe8c95ca52869d7d58db1f1c9ea100864";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/dsb/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/dsb/firefox-77.0b4.tar.bz2";
       locale = "dsb";
       arch = "linux-x86_64";
-      sha512 = "da6f0afd218345ffa1bc0b037ca20c9aa6b18597471d35d5cc8f4fcbd4f39f91e2839fe35f186577ed4445d34e76d4c8175f2df24f7bc0795f606cc6ab47db7f";
+      sha512 = "0a76df6f025f5c9fe6553299911da89da883298b9f6b2984a9f88a9e59169fe0e22052d12588af7f2fcbb249c7f71a299c07d0d05ac05fe82cc40d336bec1794";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/el/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/el/firefox-77.0b4.tar.bz2";
       locale = "el";
       arch = "linux-x86_64";
-      sha512 = "4ea4754aa0b337e94f3fec5b108c703ac80827d514e64e3e6c890e050107249367c4167b58f21177c3071c11301c37de08703136f03edc0aa901a22e2126b279";
+      sha512 = "ada58d8a5b11f27428616f2c0c2ef281256833e9842434197fd87e2a07fef415b69298996d049faf5f2f03f25cd61488f36cab11ff50627a7c6429dc394c0b33";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/en-CA/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/en-CA/firefox-77.0b4.tar.bz2";
       locale = "en-CA";
       arch = "linux-x86_64";
-      sha512 = "f6f59d13148c7e5510a03e93644b38a788911ed904e088be48cd1bde071ac372b4b047f988714ed44d1f64ca6a32502564f01780be80f6c49373119ff7021454";
+      sha512 = "cb2393594a5c6a0bf7d238892ef4b635b33510de83bf2f0221760d9ed0ff8171646568e1131058a3e1819c0b860e3ed576e78424f92a04c79b0a4536dd40d0a9";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/en-GB/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/en-GB/firefox-77.0b4.tar.bz2";
       locale = "en-GB";
       arch = "linux-x86_64";
-      sha512 = "fa42017d8111e96c4d81ce515577e1307e187493866c04f3687746647904f2f89a3f0df822ffdc2004bb0fa06aeba102e29b660e250737b2264b5015010ab869";
+      sha512 = "0a77ccb55113e27966d2289cfaca422f89667f1edca47e5d1c697726af9f1d4b979a489264ad3b493f4274be78f9ea2eda7f33aa3eb20c6677f25bd3a25e2dfb";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/en-US/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/en-US/firefox-77.0b4.tar.bz2";
       locale = "en-US";
       arch = "linux-x86_64";
-      sha512 = "5f47dbf433ab20c2db027542eb0a3dcff7fb0b526ec93908f182e1dadde112da327f84edbaf44ccb26d36c120a414d64ebb9b10a77501644d9f1c9c3d34b7346";
+      sha512 = "0ecbfe52d212737d18a8217fa0176b461e8cbc33c5960951de95e7b5597ea6043b6fce03bb3f39782363bb72f977424349c8c2acbfa3efe6fc3b752cad104f24";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/eo/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/eo/firefox-77.0b4.tar.bz2";
       locale = "eo";
       arch = "linux-x86_64";
-      sha512 = "3cd5e9e99b73694aeded24d9acc7c594bcc582eafca5867a7123c5067e34f7e96781164fd7db2b53366bd0d0d66fc495931cad42b1e3d56726c8e5f82c8aea4b";
+      sha512 = "5ab7ef5bf01fd35048e38aa352721d4374c1ad31495235cdec422463e32e42284aaab9f34c7fa7d458b7e1e00ea12885fdf5ee300ad57d0e4630e0cb38289390";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/es-AR/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/es-AR/firefox-77.0b4.tar.bz2";
       locale = "es-AR";
       arch = "linux-x86_64";
-      sha512 = "ae43f7147a3ce843488623c4558d9088690fe6ecf7153ff30da09051e9e9fe90df28bf6529a469b8d799554c8ee3ef92006e73a2cb9e68a5b71ab392a977e849";
+      sha512 = "cce7e9843d0dd45405f2782c5a863fb4968d9fe88e17843d711bd79457dd4eceba0184834a914fe9a3a96bb584db9642b283da80286cc0abb476f7202186e40b";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/es-CL/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/es-CL/firefox-77.0b4.tar.bz2";
       locale = "es-CL";
       arch = "linux-x86_64";
-      sha512 = "6ccde441b5c44514da5bf7cb9aa959f818d5c499fa8d33487102cb1a1cb98a501b1575ecc28f8288cbc4b69dc70bc76f365e9b52d4329b685f25a1ba9d1ff063";
+      sha512 = "1edefd23dfe2bc9a1e6747434ccc4f877f9618dc1ceaeccb04ce2954b56e42274dd84dc253bb11fb3994fc92d4e0811c96f97a72f236ffce6f87ed96176536c3";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/es-ES/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/es-ES/firefox-77.0b4.tar.bz2";
       locale = "es-ES";
       arch = "linux-x86_64";
-      sha512 = "3800ba267d51d9046999c931b5bd9a743d2a3481486a7ee713f76c003c863b8579d44ca53ea56f5b32c8022ffd9ee0184b7c734e5671b412f60d04653ca2c8fb";
+      sha512 = "e006afce3b0dc0203f17ae8e5cd49d8d1357cb32739818c5193e4a78bc2b90739cee52b920b7a06a891729528a32b32f64299df3194b350fd0548f8df37fb99f";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/es-MX/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/es-MX/firefox-77.0b4.tar.bz2";
       locale = "es-MX";
       arch = "linux-x86_64";
-      sha512 = "600a1aa9a0b97fe66947107ee9018740e2f7c07bd3ac51b03c0c6d52728d72f93062c9dfebb97042c9a23a85631c88502feaa6a8cee395953ef23c2addf6a99f";
+      sha512 = "0cb5f8f0cd83bffc998763d9c22c7b8d1ff59127d05383aabfd9a55f06ab9aa94da9ebb384f2fd8621e57057504faea6850464752080a1db016a1aa58732b550";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/et/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/et/firefox-77.0b4.tar.bz2";
       locale = "et";
       arch = "linux-x86_64";
-      sha512 = "498f59dc3a6faf067c8c3d23eb5754dc8cf0478b50379359122b7a8e6ead6d7c6c39856cb34f3510f7fe1a11af3e0533a3805821ba49cb7cbf1d40b1caf36b3f";
+      sha512 = "c873b291933fb6508c14fdc59934a25abd150d095ebcfafe7002cb7ea4f4820030ae9291d99edcb6cd270842c894f9958bd4ec3280fb85677828d5c924f2ecc0";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/eu/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/eu/firefox-77.0b4.tar.bz2";
       locale = "eu";
       arch = "linux-x86_64";
-      sha512 = "a5d58868468f9ccf22afe78734121e1f81961efc9c7add2a065ec9b9d5d68d8fe96b5f563a85b960ea7ff94c70e1c3aa3a9f0f1bb23cd175df549375c1479072";
+      sha512 = "6a824d37571f7cd44998c9c7516bbdbec4a1b1c2e2f46739daff297ba5e0053d9e80bd9260ce9375ca8df55ff263b90ab3ac39723fbad293b80e510e7c9bac6b";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/fa/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/fa/firefox-77.0b4.tar.bz2";
       locale = "fa";
       arch = "linux-x86_64";
-      sha512 = "02a5d946542aff81bea82ec73fe30919fe4a1d1acbd18ef194a7c8879d9b70e319abaee2e4d8b3a2671cecd28fffaa37a182f7dfa06884f83d765b8701c60a9c";
+      sha512 = "3985159a097fdefeb06cdbe4e4fc2a82aff62709aae3597cf1ef9c852995ff3dd4e3e8d9d5722731cd8a1eed20289b96f7f0d55242abd7a8bab2a0273f661de4";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/ff/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/ff/firefox-77.0b4.tar.bz2";
       locale = "ff";
       arch = "linux-x86_64";
-      sha512 = "4ab405c47fbdb83eace54b0db61c734941d5ae6c5735d50dc6800271dc59cd82de9df9e1e98f238c4726ff9319c31a8879b2f0330792289db5e4b01cd3caf3da";
+      sha512 = "5df460f642323b553e374db01f21e5dfb580d1193a158d147698d6bb1e66ef718291d61ffe39751850d8d68057df035b72e936b22e2ba1fb44b2d561ae7a87fc";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/fi/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/fi/firefox-77.0b4.tar.bz2";
       locale = "fi";
       arch = "linux-x86_64";
-      sha512 = "82f95d6462097fb2975285326ef6b35a572b4c25bf07517f3ad680a978aea95f5cd4ab946275dd74cd6aa98566d1a4288761c985c39e1cb3d9e963b892a37544";
+      sha512 = "4b294d9f2325083ed63367cf42c23d7e1b96b6b2d68bf1d16b50ca9cff8acdde75ea47a2262d3469ff001a393a3d45171e2505f86c71090a69b1d114872282f0";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/fr/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/fr/firefox-77.0b4.tar.bz2";
       locale = "fr";
       arch = "linux-x86_64";
-      sha512 = "a6df8eea8918292c18b281f5118a0373bc69aabc585d3a711ff77355a1aa95f5049d31df3bdb72087931dfc347050f4ccd791a9729f7bd3d95cab20c78da8a59";
+      sha512 = "67bf7732ce940cfe39734886a9729043786765f137ef03f2d03f932a0358011255ced10806440fa09e512ca9c57ce89ac180f5da6ef18b32d1f8a35ee422bbde";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/fy-NL/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/fy-NL/firefox-77.0b4.tar.bz2";
       locale = "fy-NL";
       arch = "linux-x86_64";
-      sha512 = "d5cbb68867369a82d84ade5a847d8574ff687c0cada8714c8a072291aa02eef748dc109b42f1b246980f1ca14060b799098885bff2d7e4c55e7ff644ccc01e9f";
+      sha512 = "dc2027781d3203c952d0aed96ba97d8b8305fdf29ddf15a6229693b2e90ef09cfb4ba183bef8332c6010b9649d036b563052ae1b6f59ea78d4502a9e2d757309";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/ga-IE/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/ga-IE/firefox-77.0b4.tar.bz2";
       locale = "ga-IE";
       arch = "linux-x86_64";
-      sha512 = "8d9a299c49949609f162f9bba7db369fe7c34f2b29d3075c607afd3c3bdb5ffa0ae0d9bb9d5ff5a5f0cd28556eeea5265b8f9809a2db36ae11209b9cbcb5b8c6";
+      sha512 = "3e06a3965d345816c5f395d7739cfd9f64dab4a9310114bc39413aa77dd63c8cea66a542b7e30bb940932d09850a9c139cd9e67e64142e5af38fcd0d0b53ddac";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/gd/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/gd/firefox-77.0b4.tar.bz2";
       locale = "gd";
       arch = "linux-x86_64";
-      sha512 = "4431eeb86c0e3920bd08db00c10185941bc7fb3f5b055b8ba114e63bdfd7b64ccb8cdffcb754453557bec011d08d87e08b6a2ce022c77fe32add49269f3ac6d6";
+      sha512 = "618dd36f73ac7307c64fade12262d90c27d6798f57ce85396f4965eeb7ee0f14fd1797c66d1676936db91b0c7b7f23cfd5385d265cf967e5adbd401b3b0f1ad0";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/gl/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/gl/firefox-77.0b4.tar.bz2";
       locale = "gl";
       arch = "linux-x86_64";
-      sha512 = "0963628808ab6f6ce65f70e09c12ca38c524992c82446a2654eb42917ee2d32dc1dae94b15578ac5209e12e0fc4cbd2f56265ae8c259336415d4a56b560be96e";
+      sha512 = "3764b131d9d8e74b06ad6aad008d23e192132e7196d52297f78dc3bc753f49f483102efed0f88329a26617748a4e810fac5fdcd00e09a440ebef051f1f62d300";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/gn/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/gn/firefox-77.0b4.tar.bz2";
       locale = "gn";
       arch = "linux-x86_64";
-      sha512 = "1b19d9ca238eb05709007ddf00ff40596b49ec771839f6b1ac21162796101701fb523c0b8ff18dc6d3428eca3ed2ac0fd3bf17c5ea91efac998ebe4b8ece6c9c";
+      sha512 = "e426f157656b2d7cfd261ee54a77c12cac0b000563dcf1873947e0f797d042d34453e8d962bf4d4525df47bbab485df353e386f7bcd9a206af7d1e22b7ceb495";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/gu-IN/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/gu-IN/firefox-77.0b4.tar.bz2";
       locale = "gu-IN";
       arch = "linux-x86_64";
-      sha512 = "c0d2fa00166926927e1985ce112a035980ad24771d4ede83143c4bb9012006c811aed2612fb1f2c4b1bfc852a7c7799309f4b579aaf86fc5b11ab216239911b5";
+      sha512 = "b52b2e9816fb71488b40888188c3be8a715dba749cfa22c601484a1203bd233c2d5db0ca767c54d6992322acace76ccc4c2c189dffc9f44687eb07f3b694a274";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/he/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/he/firefox-77.0b4.tar.bz2";
       locale = "he";
       arch = "linux-x86_64";
-      sha512 = "b2a5440b57ef85a3e3ee607e9e497e6b70e3652c7f258a2c7e98e18b5a95c8d34de908d64e464be9ad224aac7869efde785e38462fad3c284649bb9c524574b9";
+      sha512 = "08a8ea92dab9fc5e392c4b388c7484f88e2d3c8c84414414ea0d2a5936772a8ee5a3cf8a12955e0d5645f6fd439b732f62ecf1aa60b52435a3f6917e168c64ea";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/hi-IN/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/hi-IN/firefox-77.0b4.tar.bz2";
       locale = "hi-IN";
       arch = "linux-x86_64";
-      sha512 = "2ffeeb8d559097e9d67f7603c34585d8b4d1571a23ef5a9d04c47407b03c4db2d4633637e8352ad96989facbacf6796aa48eb94ad81b70b0be3f0955b8a0e32a";
+      sha512 = "421ca2e7bc9ae568551358581b26b74d935947f5ae318a00f51e3f07a34f7ab571d268dfa9cd45e6580be97b9056266d077108a97c9edfb9f096f5e29996b071";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/hr/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/hr/firefox-77.0b4.tar.bz2";
       locale = "hr";
       arch = "linux-x86_64";
-      sha512 = "91ef9459edcf44b88e9bb6c5bdf1a1d5689c99e5a44f14f4700d0821e0274e9f8c3f79388c7a97e0aa235b8ffe1099ac80a523b4d62420eba5163a608d48aae6";
+      sha512 = "3ce3d169a103c36153e817096f129215be0dbfe3f66e63bdaaf6bdb44fe7ee3d1b3a590c9aa99bd497f2dc151d224950e42fcc42533cd30496d97e8fb9bf6c43";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/hsb/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/hsb/firefox-77.0b4.tar.bz2";
       locale = "hsb";
       arch = "linux-x86_64";
-      sha512 = "8173f8c47566f7aa486266b8c0e83eadc11c484f597334aa48eebd3ed353f5910eef527bde508e98f082240d01804006ca4771aa7992290b254601d2eec6a206";
+      sha512 = "a6c6b0c5e70ce101ddc90f7405b9fc6e47ea6515fafa3821b9437f6ec51cf6766964a9b917ff97cff91a19bba037c8537f8095b5da8f5cc474e749e2747c57aa";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/hu/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/hu/firefox-77.0b4.tar.bz2";
       locale = "hu";
       arch = "linux-x86_64";
-      sha512 = "7ceb26c11204ce6b1e6c3596d9dc3e6146422cc3eb0d1ef9c06251430e32f2353ee42b4363204852d6374cc845f8b84997958d2e66af3e770aad679d0ad3e66b";
+      sha512 = "c63252d147f96cb9be6e20f9b29a82099a7dfcea61d58deb410d26d1372279e300d77dc55327bbde09a01d742256c627347e0dea558babcdf5decf2c388eb738";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/hy-AM/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/hy-AM/firefox-77.0b4.tar.bz2";
       locale = "hy-AM";
       arch = "linux-x86_64";
-      sha512 = "cbc66db54c574aca15f8e2726ff68910d19a67cbbed9e2b63518976e3f614b4f5f6928bb7cdfd5c357d7152ef04ffe1a311656125ff5cb62e471ae59213b79e9";
+      sha512 = "07557abf8c286cb1446f29c8439b7fb8ef3ee90aef8914e78095a0461531f8247c4cd8c087a750478ec9ac72747aebff98d9011efdf06a4982267cbce86d8bc4";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/ia/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/ia/firefox-77.0b4.tar.bz2";
       locale = "ia";
       arch = "linux-x86_64";
-      sha512 = "19325c8a1aa3067fa8df803b93f124427519020903ace8cf12585711634f8d546662166f11b3944880dca5eb79ae87a9e2d0e4e273d95543a4641e9cf4324ebd";
+      sha512 = "1195a441c0d20e0cef92a4790ac921b4289332f6cf2bd33efd317aabfad274c39adf27072cb0c6d2296011769abebeb4bd314a96f4e730e090dd53670c05dce1";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/id/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/id/firefox-77.0b4.tar.bz2";
       locale = "id";
       arch = "linux-x86_64";
-      sha512 = "b74338470d7eb1aecfc75ead675e2408df33fd4841ab4953cadadfb9a7f6169f8a10c4896d4d48fe86113d3f1ff312c4298976ef8b997c26d6406f8598b19a5e";
+      sha512 = "88d86c3f5944e524699e9ed0f90889e27f3de3b7b42a08449994f53fafc5256ae4f04cab4a913eb11073e6cfc7fd27f169d7ae7209bba2a447d0f7acd8c39d36";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/is/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/is/firefox-77.0b4.tar.bz2";
       locale = "is";
       arch = "linux-x86_64";
-      sha512 = "cb3cae07b27f0d485f9eb70805671ae50325491d622dacace2a39606efd7a72e46220e4981ff012f115183641b8e00271ab06c5ab2e8bcf3baeda040546c8b12";
+      sha512 = "e242e39278cb0ea24bd0253161674a966fc0b05590edf2072f3393e8acc8a03988ea49ecc2654c6c15a1cdecbf5994ed61c577c56fbaa5197b982d2573bad1de";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/it/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/it/firefox-77.0b4.tar.bz2";
       locale = "it";
       arch = "linux-x86_64";
-      sha512 = "83b7175ff91bad6733db2cd095172ef943867aa2dd911c6ec857dbeaad8cf4cd906278f3b8fd488e8905cd5d5574f727066ae73e92948d22804dabe16b4a11cf";
+      sha512 = "015966437f2327be31a1bb1d9a7e70adc186c5b20d3efc7321e45c45d7b421fd12749b82e07ba2b6c0608bf5a29ba6c079727fcdc79caeccb11947e35147cc4e";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/ja/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/ja/firefox-77.0b4.tar.bz2";
       locale = "ja";
       arch = "linux-x86_64";
-      sha512 = "b97a3c637b1632b6a6285af946eb0a2c178d8fd901cb3a9b0fa5b62d14e3bc314acedd504153ae111557b78a2edbb056bd4a255f5971e1ebad3e335879dec40b";
+      sha512 = "2db6a8aa0313c913faca760f60a50b4f4a641033f50f6a3fd7bbab7be5359fe8b06fb1708d2e6600706622f5f7eae478bf32965e7c88cd33bd7baa0db1a74a24";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/ka/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/ka/firefox-77.0b4.tar.bz2";
       locale = "ka";
       arch = "linux-x86_64";
-      sha512 = "2f5ae830c52bcdef8fb47880c6941d5aaf4830139b77c59c8e188e82036d315f57732633ea785c54a950d086ea02423e97ea2ac01105b5d2990821c7a15036be";
+      sha512 = "d232b0fe777f7f1df334fd6affdf9679eee5e0e17ce34d7a81cef279f736301c1885a4acb90f41d6c01d0de1a4027b45287b43f3e1e74375f600249930f0b492";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/kab/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/kab/firefox-77.0b4.tar.bz2";
       locale = "kab";
       arch = "linux-x86_64";
-      sha512 = "4be9c49a6b6203f2f3b3aa3b5ee2c3246d77409da5a7b7cde2c14a3fa592eba87715199447df96688e95d9905d6f1eadaf867ffe1d01be9a12feb03255848c84";
+      sha512 = "01b81e8cc4eb59d6df9a884582786b04ed364463701e737ad200d9dde99356439f1aa2908d93a1f095d2dc35222fa4d3201779a35f34142123e3de59a6eaf863";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/kk/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/kk/firefox-77.0b4.tar.bz2";
       locale = "kk";
       arch = "linux-x86_64";
-      sha512 = "d15c5f6fbbe9b16510e94d1cf49f36fb758a97af5e75069f38b33aab8be007812d88babdb8aa365fe3e4c17a822be234111885a2d71ff335bd7ec6703e81434b";
+      sha512 = "4b7d645a68ba27b8dea59cb3f49498ea9acf089623cc0c20d4c22102643026386afbc84628ce09e18864531998c966d6c13c14645cb8d413329574b54f91cdb7";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/km/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/km/firefox-77.0b4.tar.bz2";
       locale = "km";
       arch = "linux-x86_64";
-      sha512 = "351facfee64d07ffedd0e5509e8b796d0432c7b44ad29d109c50668adb8fb13f408026166a49f37a92f99bdbf7e032929a22088d4bc42c14169449234841dc90";
+      sha512 = "662df518d6bf4ae80c6bdd67bd2aa0b61add0901e4caaff7672146a1648d416fb5a570f1f6b5d2bd384611826ba77b04c8fd6ff382e1569d022f49fa34a8ca0e";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/kn/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/kn/firefox-77.0b4.tar.bz2";
       locale = "kn";
       arch = "linux-x86_64";
-      sha512 = "dab3f1437cea072c466c9407fdf647f368838bbb7c30177642bc1247a8002874f832d0661e8a3aa32df8c0017f8c664caf6125b6989a113cd08f9c874753dfa2";
+      sha512 = "9f40f187391af6f78aaaff84367f69782b8d3507aa2d0f2d01740fe9e3c94358863abf35329d08da5c809153bbb5189cffe6b7bc6b297bea8add9d2ec812726d";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/ko/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/ko/firefox-77.0b4.tar.bz2";
       locale = "ko";
       arch = "linux-x86_64";
-      sha512 = "b62dde501b06b4d825d9ffa8008b45a40bbfc93123df07136128f22c7f6e1f1cc42a0ea7e97c1a962a7b1a1a23bccd5eb66785a246781769b22bb43b8ef451e3";
+      sha512 = "0e1863fc046a7b5dbf3b99a650906a47a940a364b819e165a10ff43142c1bffb289372cb5108bc648ab4712178dcefe54ecc2432097935df77db676ce7c7e982";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/lij/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/lij/firefox-77.0b4.tar.bz2";
       locale = "lij";
       arch = "linux-x86_64";
-      sha512 = "9fe6488ed61c360ec1ba0d784409938159637c96abff94ebe18f198a8c0a72b052b5b0e6b5946339cdc5b5b3288c8e76811704366a4e9f9c498a9041955f7df8";
+      sha512 = "ad094d9845a1e5400499636d6d6ef54dcab87a3caa117582f9d043d9b9f7f3695d1e9a2a7ec8e0b67a4b20cba4e6b0a1ebad6af59bc8167c8b6ebe8682e3208b";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/lt/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/lt/firefox-77.0b4.tar.bz2";
       locale = "lt";
       arch = "linux-x86_64";
-      sha512 = "804c3639ec0275d844f9ea37b1ccf5f259c50301cd5ee719b6be07a5097218937b5337a25d375c0d534d59143af3fdb338809fd9490a898d226e9cbddf39b6c8";
+      sha512 = "b21deb61f4e2eda40b656c54f9f36993597eebf2215667523930a1c42133bc59d9190038f462d79cbe1ca89329bd5e3c64083f0db0fb126ed957861df2851115";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/lv/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/lv/firefox-77.0b4.tar.bz2";
       locale = "lv";
       arch = "linux-x86_64";
-      sha512 = "14b263e7abfdad1ce738d58bc30f054f80099a7513ae443d32aa8dcde6b12f2daac56aefe9d3cbc2db9f9cab573a5ef2b046b8e8df9d5417cffea44d109d1403";
+      sha512 = "edbc41c2f1125fb667fa135e34bac37a43170720ee8c3d6f1d244563985184eec53ec0c9f901880d5512a1d2eb82a67d6d180ca45f969476d0332243c61a5949";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/mk/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/mk/firefox-77.0b4.tar.bz2";
       locale = "mk";
       arch = "linux-x86_64";
-      sha512 = "068eae194df8e756a668b8e372a0790ab8fdcbd5c54b823c82106230a9cba32b5b6e530de7a981273c67af25e5d329da2c543c8a5c96c91f010d19b6ecb25bb9";
+      sha512 = "f37c2233805c431c4407fe9140096c3cfb99ef9a3faf6be7424db7e365c236096dfe07399a683e9de1d3569ca8e5ce531f55abcdf2c024a5e96857e17be37e41";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/mr/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/mr/firefox-77.0b4.tar.bz2";
       locale = "mr";
       arch = "linux-x86_64";
-      sha512 = "6775e61398e028c2a6dcf9171ffb3d8fd4746653beb58e8c012f3256685e545abf4a62d53d67aaed3a2f04f216dedbb14a09920f24c2b6bc288fd29caa1ce2f9";
+      sha512 = "8e1d2b63da95558afe35d81b4ea87443050f013f7516bbcb89fea2917679a40c103700a3f40f457315cf090bc3547d7cd0decd6fae54687c3b8658ea31f649c5";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/ms/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/ms/firefox-77.0b4.tar.bz2";
       locale = "ms";
       arch = "linux-x86_64";
-      sha512 = "b66a91988d816963731c823f16d001b89ce14928caa129ef90dfd1f01e3c54cea2ddcf0e5f7fe34ffe23b265c0a64715c3877fe0c5c8365f80b859d3e06e84ea";
+      sha512 = "249720875f00ff8b7256f004253fc63a13b6b3811b57fbc9babfc43dfe221da428cfce83d0ea6a225a4ebcb0c95300eca256ace6211291feed8d23b415545bc3";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/my/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/my/firefox-77.0b4.tar.bz2";
       locale = "my";
       arch = "linux-x86_64";
-      sha512 = "29796ba9076ab6c46f16fc06119a267861b34652322397e77872a7570e8375e3efe88c3c08731cc8909d817d3eb71e269f7d245e691b8ba4778bb653a766914b";
+      sha512 = "dc55bd0a38113698c60f72724f1537a8c4d2c7744b80881e33d386f1a8ba78969d3b59751bff2006d976f049ed27393e5cb3c70708ccc8b9f0da2edda03f05fe";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/nb-NO/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/nb-NO/firefox-77.0b4.tar.bz2";
       locale = "nb-NO";
       arch = "linux-x86_64";
-      sha512 = "d7fe426dcbd53043a94d143a038fd901875630627e98547997be62b3319d5f2c2172ccf9315886d97d30c4a041a099e0ad8a229e840a0f4061faa9d6d3c64361";
+      sha512 = "def2dc3cc593e613732d605cd76e85fca1c82ed7dc2a89ffb20c375c641f2ce2700e611f0425f60b3b4fe2678978da2f45fcc919ddfc3a8bfe2bdc22c8536171";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/ne-NP/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/ne-NP/firefox-77.0b4.tar.bz2";
       locale = "ne-NP";
       arch = "linux-x86_64";
-      sha512 = "093ee3c1d513adaff69bf84f5b9236c245c4580ae25f7caa642be239a591ad9242b329f15e2dde0969d12223cb6ab8decfc657ca440e344a87e42dd880450adb";
+      sha512 = "6a8667b5abe55cfb22afabd5e84be837d0d22a0164910d50d9481b7309952b019005282fe0bf181dea90226e967c6e0fbc9e5de93d964197f7f0d908a964547c";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/nl/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/nl/firefox-77.0b4.tar.bz2";
       locale = "nl";
       arch = "linux-x86_64";
-      sha512 = "e912de72ee10ac764cccf1243c0c1f8fcf159d6ade88c7ff575a5f7a5175efe8086d8b4ad4c9a72cd65d59186665d0e11abc4399b0692428bb8c93d025de2f9f";
+      sha512 = "37e2421cf9511565a2d90ad1d276eafeb6d35a255421ad7e7d62419df4f06aa29a4713cfcc77cb958de83864056e3668b99741aa2c3a1dcfd14bc9f7a039382f";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/nn-NO/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/nn-NO/firefox-77.0b4.tar.bz2";
       locale = "nn-NO";
       arch = "linux-x86_64";
-      sha512 = "52c57e140593211af5abdf729d4dd45be242539aaad4688ab081d311804d56afe05ac6ae3e21c439a560f5213e49abd1ae0e5650f091215948ca514ad3eb7e20";
+      sha512 = "6c44923c13ade0f7118a553d5ace720fe73d829237aba2426529c07f53230368e535e696f07e6b2daa72119a81849ed80499c8ab97b20c7def2dfb0e65187ff8";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/oc/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/oc/firefox-77.0b4.tar.bz2";
       locale = "oc";
       arch = "linux-x86_64";
-      sha512 = "d249ab86026370ce7f417ddb7d7cc0a4fc58563a1c12388a4e1628938e3af8a1428f2e43cf7ace0c9e455e4b4999942221fc3d96723bd927c50f7e45c7bc1a1d";
+      sha512 = "f3dbcfb729eba2774ff879749b8ddbb1eb40bb653c86a92b476f5e836893fe1022158f56748e83b7dca75cd3ae53b2abdedb44af14efc497ada6b0f2c75dd9da";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/pa-IN/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/pa-IN/firefox-77.0b4.tar.bz2";
       locale = "pa-IN";
       arch = "linux-x86_64";
-      sha512 = "7d5d1861559627f9a77160106dd5c527d09656be5586791c2bf2a61292b1cb1150c545ff1f39a6744453af58bd44777b9668993a10e654ed4c8edddddec12467";
+      sha512 = "d285e9091102b94acd9d102e9ae431ef344a4dd69bb3cf9505e372fbdbdd99abf783b60f91ec5a13edd1b8e459fad3bddde67b9b39488285e84d99f8019bceed";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/pl/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/pl/firefox-77.0b4.tar.bz2";
       locale = "pl";
       arch = "linux-x86_64";
-      sha512 = "24a419ca7b8c82112bac80aa9d956f3198cb324991492f9f66bcf0d64fcbe5618a2e654849dcb5794399dad32de91bf48bd3bba70003e02b9bf28634b8d4b267";
+      sha512 = "decf8bc70559276ecb0b8a61d6c1c8bc1ec2a20a30ada0b899af1eea893a95f5377eea5b14480819e52d54a07f59350a517bcc93d745cb1a4c0909a954483b9d";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/pt-BR/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/pt-BR/firefox-77.0b4.tar.bz2";
       locale = "pt-BR";
       arch = "linux-x86_64";
-      sha512 = "cf33be7018dfffc891e4cac9950ead0274957b9a44e27bd7924abd62f93e69b575dbaab1a663ebf829a05283f957dae0a7442abe76e8e1a8a6e35e12be6e2821";
+      sha512 = "124cc1a369c8a6d762ad9b2792ad2384a8db6a83ed81c48fb041eaa3a73dac6ae594e6245b3f0ac596049f563109e4ccc3f3594d207ab71e8a3a9b5e3d5c5085";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/pt-PT/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/pt-PT/firefox-77.0b4.tar.bz2";
       locale = "pt-PT";
       arch = "linux-x86_64";
-      sha512 = "c368498ffa8eb48801634fa6b50a74a563a28d4fcd23e4634eea52fb6ecf2872e4cd91aef5799afd8dcbf6020c7f694dd3eeff1197c3cfdac63bd72acfa7d7cd";
+      sha512 = "85f98cb16d1db84aedc3715c1bd97c5aa17ae72abffcf5636ccc1dd0480fe7bc06a21d0c8908688b6076ae65bb697db2d6d223beaf529ff6f6d800e9f4ff1c0c";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/rm/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/rm/firefox-77.0b4.tar.bz2";
       locale = "rm";
       arch = "linux-x86_64";
-      sha512 = "d2064ab0dba1c122a599954efb01e4a68f189a1ce1d5059d60373e8c4b89c860d6b6a68c1e58afebe65107c3f8c5c5f87e771cad61efe7449e86f8ce25bacc5a";
+      sha512 = "208f45aba393e2b7f68a87f610ae09ed222793ef6c0bfa787ca514eb84c89d744fb6da96fccb363ffba9322bfb824f51ceff29ad8ca9c0217ece56f5fc2366d5";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/ro/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/ro/firefox-77.0b4.tar.bz2";
       locale = "ro";
       arch = "linux-x86_64";
-      sha512 = "64d566ac3acb823cc062dddaa33e1ae321edd3a4e54b02e317a04595bbc145ee4cd06f3f84b20d1853ad6d0eb4cb7b13bb10bfc8383799264342a409e2254dd3";
+      sha512 = "7a24300a8c5b372bd753e8bf15421d10b373c5db326cbb17c89dc74461d47ce3b37c482efd220cb776279577e9b22a6857fffa2ea8c5bb29f08ee9b6815feba9";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/ru/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/ru/firefox-77.0b4.tar.bz2";
       locale = "ru";
       arch = "linux-x86_64";
-      sha512 = "2240c612c9d746774fba47019068391d6e08fc4933b082670269cab1416ce538b2bf9b948aac994e81a31a52b91a11df6968b847ce0e843615a75b8841443c23";
+      sha512 = "0dbed83785474c8901512c54e958a2faddace6f096604902e292b6a8831649c6adb9e561a7753dd8f95c61859ec3684ee8a2b178962df75cb41df42168269566";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/si/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/si/firefox-77.0b4.tar.bz2";
       locale = "si";
       arch = "linux-x86_64";
-      sha512 = "f579d1d21cb45d91394b9a08e1b960a43ddadd7040e417c20e66e1dd4d3f7ea3a8963ab8334e49cb22ad6eb2ef81ba98eae1298acab3abfa512fffb6024da622";
+      sha512 = "004b6c1f3e8a5f53695220535c72a937f6f9fc0a2ec70fe3b9d24966c8e64d629d9ac6582bf067b20549318b23361ebef86c020eddbb3fb4bcf0e82bdb86e478";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/sk/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/sk/firefox-77.0b4.tar.bz2";
       locale = "sk";
       arch = "linux-x86_64";
-      sha512 = "6d2436ef789404b6d7247ca222cda81ccf518b91bb854d7f53b6c2c1c68b96cf5785bf6b768e49a0b0a4db02fc899c72969ac0c1441ad6bfb8ddb944e2388d8d";
+      sha512 = "3cc900ed882a48f786e13e7af151739363803f6116108784ea471ad086c8c4677b43014ac0c77d09b2f2636a76edc9193eabcab8426eae4ce800b2f644425b4a";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/sl/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/sl/firefox-77.0b4.tar.bz2";
       locale = "sl";
       arch = "linux-x86_64";
-      sha512 = "4ed452c03a08506498ec2663b6fab477b2aa52c9505085b493d799b19e5215ac72a90ab642ab2ba3520c609909b93a5b176d5f13c79066598492e7babd94ecaa";
+      sha512 = "8291aa174f048e0b713db73e7d2a6eeac91c9bc18988961891e24026e1aceaa605b605423ad4340d66dc70c42883ea5bf888cf3ad7e64c5224ea61016d870047";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/son/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/son/firefox-77.0b4.tar.bz2";
       locale = "son";
       arch = "linux-x86_64";
-      sha512 = "d3c77c8a85dbb280f75068ca49891de95fc081b4074cfbd569c773fcfd4d0b017e2b734a6531dabc41dfb3e3f7accb51d47e7cfcff2bae6f230fed8d69db2073";
+      sha512 = "7d55d2d1541768374a19a49eedecb51917bedcec5b2d9f12a9e24337248f5630c51f8d77ff4b5af9340695ab6e37c632d1cbbcf97aa92e1eeb6eede14913bd77";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/sq/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/sq/firefox-77.0b4.tar.bz2";
       locale = "sq";
       arch = "linux-x86_64";
-      sha512 = "94aa56c2d731533105c9e1c7d20862ca9cfd5729fd474b2ca784e2528f798915e9dc177e5966e2b5bb77d6eebc7962e6564f1494ecc284a91175565d25451cdf";
+      sha512 = "72f9aad9ad47a3f8f2a16f21a2dc32b94c5308f48c7c1683129a312dbfdf72a8750502ce24f8c5ea09c56b0b9521e474ea17dc924dfbc84b22385cda087106e8";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/sr/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/sr/firefox-77.0b4.tar.bz2";
       locale = "sr";
       arch = "linux-x86_64";
-      sha512 = "3785e6ba189c2ec41f56282ca8925c8eb14d68157c5c035e90fab09f27941e67c9286298c07c31ab0792488f2cba86bce166adf76259d10cc3007f5047847392";
+      sha512 = "ee623ab6ea3abb8ce02b1cd056c8e1f1439d5cbcb1d7262e552b121eea242ee72df7de43ab706126b14631927654ed3aac6520f10b7eabcc0b99545c6df645c4";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/sv-SE/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/sv-SE/firefox-77.0b4.tar.bz2";
       locale = "sv-SE";
       arch = "linux-x86_64";
-      sha512 = "a98ea8c31d5e6ecf3d3c4b0def2d2921aacd901d095ab53aed1da202937022c073834fcb1d3ced826c294c18660d2e4888473b2f8f9e91083bbfd0e040fa6ae5";
+      sha512 = "2dfa3d94008506e69adfabd450629f1e1d9d05db5370de86c95cd80416b979d8e05c5b3a69ba3f06d0eb5e95212c427002887ee538f463789d6e3f9da771a55a";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/ta/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/ta/firefox-77.0b4.tar.bz2";
       locale = "ta";
       arch = "linux-x86_64";
-      sha512 = "5c64882b2fe34cbff29ebe7668ba96526abfe29cc599881331e048da2655ec735f8425d98f64475073e86508626b464364e3a7212b44ac297e6a50c7fdb5b4f9";
+      sha512 = "3b92b01950b66d1a570de445a19a7751e1f2d2cb98796498269d5e5e2410e4e65fdbb0b35e7f9171418a8edf94cf69852e3294564c2bebbbec66e4dcae57802b";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/te/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/te/firefox-77.0b4.tar.bz2";
       locale = "te";
       arch = "linux-x86_64";
-      sha512 = "1506161ae00a4fa203cce5b31779a38f0e7df94021123cbd57197cff807a4a6ab2ee9907240b70b55e6795574b4074a83bd692d2b4ae208438a12357d6a898d5";
+      sha512 = "3f16762eb93ce7c389952da184691aa296c7cadce046d000f6b5a70ba51c1bb74cdd58807b8b0d83d54798b7852a83200de4fd8be684dd93deb45d44572075c2";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/th/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/th/firefox-77.0b4.tar.bz2";
       locale = "th";
       arch = "linux-x86_64";
-      sha512 = "97950bd4c56df1defdcc7f6f1693dd6fd0065805d63145aca80242e2d5a83186585dc1a165e7fe9a0dde52a8f60fa6b32ee097fe0febdbac5937a410e654b20a";
+      sha512 = "cadd45ada47c5dfd7e587cac67e496b5417752f4699153240a2c811e14d6e42682c381a9161d9f27da394150d2d9d34d7d0418d693dd54174603f0b53869664b";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/tl/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/tl/firefox-77.0b4.tar.bz2";
       locale = "tl";
       arch = "linux-x86_64";
-      sha512 = "994980dc3ad618140b0b422db46cf19cdaeb99c4d3202c426c415494812b5cac525b43c4b290fcb58ea66ab9330680c4add11e8ed92a5e36b7daeab19c96b4bf";
+      sha512 = "316748d8e4b15671b9c6d85d36ea41f6ee03d4a0a3b572b06f945daed72198169174cb37d03d7dc7de15e295afeed110ad9bf427b9d66011fbef9a090c54cd3e";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/tr/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/tr/firefox-77.0b4.tar.bz2";
       locale = "tr";
       arch = "linux-x86_64";
-      sha512 = "65558235961baf87812242607d8b77f6e843bc5828e79002d55dce462bb2d40a00ccc97a9e83de56777d1e0ca35991a2c577ce40217964c481930a4081955289";
+      sha512 = "8f8fd43eba863f0cf011e5a3d9052f7bd39144b3b8b62b421f80244386b76a57f6d0b941c44201fd6b96b4b7d3234ac7e78b6a91652281050d22bdf16b180316";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/trs/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/trs/firefox-77.0b4.tar.bz2";
       locale = "trs";
       arch = "linux-x86_64";
-      sha512 = "cbc3c626919406af47ea8a00e01fc8146838042a8b7a04fde88f39e8b21bb3ec8c15b9ed2b327f5df1bae621427c8c2917837a29c95f27b1bade9d82e4eb93ef";
+      sha512 = "1fe9adea8f6bc61a2552c48e89e874a7f115cf6a61d7540c8b7c6637c194646350aa52dd767e8a7d55c4b9fa1e32fff07268d29d58ea6ad73fdd5c73f22b213c";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/uk/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/uk/firefox-77.0b4.tar.bz2";
       locale = "uk";
       arch = "linux-x86_64";
-      sha512 = "70ac4bcb16191992de317cc6dbe2f3e8d6ccd0b7bee0568d7a2272429bf164610621f53d6d3817ab6b3c7643d63db243273f6e99dfc5c5133dab4645f9824174";
+      sha512 = "fc4b69551fe65d5854be6c6f34be8394179f37953f9c07feb6a07618f59be7f7e16e30a8ee6f1da8dba993964855604d6bb35f9f410b76d6b07d154a09fc7d62";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/ur/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/ur/firefox-77.0b4.tar.bz2";
       locale = "ur";
       arch = "linux-x86_64";
-      sha512 = "e66011a9db9ff2512dd3b2a338440ecf268141200754b0dc09c484d1504534b109aeb83364181b3bee7b534ea078c879ebca1860af63c388689517397055f670";
+      sha512 = "ff2aa29f719ed7aeb75652bbe91dc8cf05acc56508566bb7d9b503be2bdf500cfa24757fc43e3de1d71747cbe84396a67a782242dac5728708dc04c741caed2a";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/uz/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/uz/firefox-77.0b4.tar.bz2";
       locale = "uz";
       arch = "linux-x86_64";
-      sha512 = "e09d595c56d8fb54592a046a6e4f9868a1bcb2bb638cbecbb87f94000127d0f3acedca67ea7f8db15445cd2142052873bf73ddf4df2fcea16373c614d6501728";
+      sha512 = "ef41379120cd7401b7911f4f91797c66f36241786b43b45c192ae480f2f6164965303e8a0dce513ef8d81fd5c2dd6be20ff74700a93fdda8c6f4690c37db0aa3";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/vi/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/vi/firefox-77.0b4.tar.bz2";
       locale = "vi";
       arch = "linux-x86_64";
-      sha512 = "04d5647b360d52ddb714c25443b55558b3d54fdb31a385513832fba336e7db28a8dc27653ceef32e72a4dac7cb771e82178b6161b55917c07da839e80523a8bf";
+      sha512 = "e9dc2f3a99968a0211174289d8976ca65f90f69b300f4b8ea91f878767de29016718567c95c64196b14bc60d257b9ef7e1bff7d23a19b0d8a1440bb37766e977";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/xh/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/xh/firefox-77.0b4.tar.bz2";
       locale = "xh";
       arch = "linux-x86_64";
-      sha512 = "bc564788b8fa57981b7963b584a445d69e4c198ae83d8d6ae1a5e4402796492bc2cf92d0119a9db067f75577240b0e9d6afb2f38fa94e3e101ce6481b8406fe2";
+      sha512 = "6c256e1814011858d637ea0f41384ce221cd7c84da9651f759260ac6edb3d2fcb9b18753b958ea6c9555ec182b78dfe34552ecd8529a908892eb63254ca98da6";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/zh-CN/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/zh-CN/firefox-77.0b4.tar.bz2";
       locale = "zh-CN";
       arch = "linux-x86_64";
-      sha512 = "38fc3b4eef5cc6ffe867665d82dae4156ea2676749a9dd0b15bfbd9e01798829570bba75e0023ffdcf9b104ebe85911586eaba95868ab0773b22e121fc75679e";
+      sha512 = "4777aa8cc5c41e2500d59661ce0a222ff38030e58871a52d69ffd8c7b46f260c84513dd1f07d0f90ed422a2192b1c8ed9b1b2f8f4d2977bd7186c5917cbc2183";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-x86_64/zh-TW/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-x86_64/zh-TW/firefox-77.0b4.tar.bz2";
       locale = "zh-TW";
       arch = "linux-x86_64";
-      sha512 = "73477a782280c18dd42d7d62e26cfc5674201d3904d155c2ac712251ef8b65f422b522804104d7374865cd7e8286a8ea9291cbf7da37d412a1cdf8d24d18a3ae";
+      sha512 = "28b866dbe6302769c199dd146d193f00a314c55bc0573abac89e21f478041f4b14c564717d11e9fd75b461772d1c4858db1c57318d0096a5b67ed165f966cb21";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/ach/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/ach/firefox-77.0b4.tar.bz2";
       locale = "ach";
       arch = "linux-i686";
-      sha512 = "a35694c831c424eda7b6e5069c1b03d1e6b2fba051b3a29a7e8ebbded9b3b12fc1fbd39131d86f1c0d28a728a9ef2b7c8f903f6ba792d522c5e96490cf68563f";
+      sha512 = "2801bc2be545dc6373f1068b3f9756842479c56c91312874b6e8f71decf8fd9fb9fb7c57b29c155f19f1ea041d4a9157c633d37555e6a0a7274f46b404acc931";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/af/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/af/firefox-77.0b4.tar.bz2";
       locale = "af";
       arch = "linux-i686";
-      sha512 = "9fdc8e1e39d2fb69d3afb64f676fa85fd674b45eb86d4d4735df403bca27eb499be9e7a6f5f9e67cd3e588352adb29ee805b403f35a859c3226507684a69ecc2";
+      sha512 = "a0ab87641a8893f63600920978534ce9ab727ff74dd1001912aa8df3d2cf35745598b37224364175a340208a6cf7aebef22ad81aa3c4c955f1cd9aeb9a69fed2";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/an/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/an/firefox-77.0b4.tar.bz2";
       locale = "an";
       arch = "linux-i686";
-      sha512 = "1da6aa658841d59069bf57960f9c5888e879056777e4c227037c1745648417356bd87bf062de6afe41058a290998e7e080ea7fec895cbc86619d0466ab0bf64a";
+      sha512 = "9147ebd11097dd5ff9fe3a07c5142f037ddb175b1eea745177fa9a94d18eaed02487a359560ca7728093636470eca4e9a8eb6a2c0573b58641e9f0a689f3a25e";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/ar/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/ar/firefox-77.0b4.tar.bz2";
       locale = "ar";
       arch = "linux-i686";
-      sha512 = "8cfc1c08b728727053277a60c19e289f0d0407e01cb2da5632cbbfe5ab48f751298f4f83930dfd5907d4be8973a4aeec3f3a719dae16827f48f0eb0d4151cd03";
+      sha512 = "bf3b6ef34c0e485a8fb228aef1c400a020f10fbf9222b1b446e7c72575a8b3c916c6c3294d1df63aef236c9ca87c927bc9c1cddaf8a2cbd6a0727d8fc0eb6148";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/ast/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/ast/firefox-77.0b4.tar.bz2";
       locale = "ast";
       arch = "linux-i686";
-      sha512 = "96c7451450e0d6e133a6576b098b37dfab5059240a6107fb95be17a82e9600ffc4003b60918f4ccd8907d8aef814d55a79a61107504f41fe086fe3d6c83232b1";
+      sha512 = "48f667dcad6190147b1ccb0d82458077bb66ce6e9da9fac1a8a8732754736185f01ad114585f7e566c6bfce48cc9d5c2a3bc3f94e4dce5896ff51fdd52d0a637";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/az/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/az/firefox-77.0b4.tar.bz2";
       locale = "az";
       arch = "linux-i686";
-      sha512 = "0211b3ff84eb9e7e9f6a0c81a141273009a2afc7ff237bdad751bcd68a24b60c9e9c896a836068d3373f0a0e6469fc77ce8f502197cdf9701ba033ab63eb5e03";
+      sha512 = "246b072eede0c9c997e85c1ea4e1e33bdfbfa58de4022e37a5b7e911ae25c6d152f3c6cb5869b2e45d0966ce4c2cb7efe09b05bf099a51dbde1cf9a03b97f3d0";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/be/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/be/firefox-77.0b4.tar.bz2";
       locale = "be";
       arch = "linux-i686";
-      sha512 = "e268741abb735b0425d42fb21a1a70b7035f915122c64e45418f2e61a3fb5f9c123b53e93979c96e7a183b8511cfeea4c3c6e3af87756622f4f8d049657a7a4f";
+      sha512 = "91fc39407f1a6b4dbf0c25bae760286a3c8000b978b490d169241e8fed72071234d8481411c4db826b99854b4243539635cbe603d662fc24db1511d30a04fe27";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/bg/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/bg/firefox-77.0b4.tar.bz2";
       locale = "bg";
       arch = "linux-i686";
-      sha512 = "3de7753956fcee2d2697f2c8a3cde18719621ae4c728b190d43b7e936c39543d6d6dae3ca593698931fb17b0270a19840377ec9392d1eb8bc591dcc7fc915404";
+      sha512 = "7e126b23c398c83d638dcc185685a3df7e060f3819cc1e604661cf5cef24dece7e2d79479020b05a5addba0d1149cb6b522a184deea8c5e86d588b57d8316d03";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/bn/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/bn/firefox-77.0b4.tar.bz2";
       locale = "bn";
       arch = "linux-i686";
-      sha512 = "ff9b2217e043c7cbba98f9993c729d23dea838e6f120c6adcbb4d03ff127484111ac2be2426de2134dc914aa765550ae62a464822ed31b24231fdfb50d295610";
+      sha512 = "d67b62076cabfcd1d379f04d0c49e88a6a3038abfa0f994aa6f909384cd54986a0767d9c5c1176f378a7ebf2b51595bacaf76bb0aa412ced5fc820474b4886f4";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/br/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/br/firefox-77.0b4.tar.bz2";
       locale = "br";
       arch = "linux-i686";
-      sha512 = "805d85cad7af9264c1e8e3534b6c6248573ae445410616a8d74402cda2273b68dfeae4d47240e0247fb29b56bcf6f2d627f4a872afa8eda3d8156f14bf8851af";
+      sha512 = "2fdf55938798a8e29ce8866852ec7d752f5427c2c7b0b815d9f922d7b7949da6cb871b0627133a0189aadebac7f53a8b0952e6370d1d7171d3291ffa914c176f";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/bs/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/bs/firefox-77.0b4.tar.bz2";
       locale = "bs";
       arch = "linux-i686";
-      sha512 = "40f56cc3fa11d85b7e9e8d770ac5bec91ba5b8203e11a0cf898ef6bc94d58ddc73d6919e5c56a2e79a846393f28922233211784e693f3da63ae9315f3befc80d";
+      sha512 = "301fc3f78776a4429e2174e21b29224624b01745af7746ad618bef71016db125c7cd11e9bf865bce4b0a9fcccb9124efe4e25593bb9a3563faa7d3c63da5f632";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/ca-valencia/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/ca-valencia/firefox-77.0b4.tar.bz2";
       locale = "ca-valencia";
       arch = "linux-i686";
-      sha512 = "00dafbfb3095d7b76d1bf08bdbe5e99cfd207b39ae2a787eacb39ca412f1b2ea7c4fade4c99715f44cdd774823c4929d0efb65b40757f1b86faec738d4f11493";
+      sha512 = "63b9405888d2cc6e2280672b44130347749c65202607cc9bcd3b8ddba72b01e766b5c60d0ab4c47593c2bceab611f515adbeaa3df6e69bc20f478e89a3d66d6a";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/ca/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/ca/firefox-77.0b4.tar.bz2";
       locale = "ca";
       arch = "linux-i686";
-      sha512 = "24c21262e498e8840cba3f8411d8f46108f736f10bba2a0c37ad9fab6e0bc773f38ac086334d3d572e19223309e9d106035d3458e05c9b7b8db237b7bb1e1984";
+      sha512 = "bfe80bbcf41a896819ab41997c5af7200bde510190b8c0bee9a7a08b27be71f94e9eaa344886220c8358159306d5fae555c859214d882b65b4c9b864758f14bf";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/cak/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/cak/firefox-77.0b4.tar.bz2";
       locale = "cak";
       arch = "linux-i686";
-      sha512 = "fa849173b8af4d6be6a499734042763d2ac532e213cb863a611e66e405acb5df7a51649bb1f9509ec637e15c055fdaac63e380128290623b6d3818e528a9c532";
+      sha512 = "53b8da7aae4032ea7ea694ac7ca7883601bdafcedcc88d9c74147e23ec0df11493fdf6e7ecac4f5d0bb97e6704541d7974d541c7e82e19188f4f03b396af72f6";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/cs/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/cs/firefox-77.0b4.tar.bz2";
       locale = "cs";
       arch = "linux-i686";
-      sha512 = "5b718c2dc82230343e35b8d45725e9f7c331cdf5716d973d671b7465e06d50e92e0a353c73c7c31c33cec1115b9332e2457f17f6e5fcf8f033bcf7e222802267";
+      sha512 = "824fc08c27bebb1b4fb3da394158b98c84b4dd786e9955b7f10e9925fd0afcbf59892f7368bdf9f37a2b125c638d4a98dd24285878029e8b971fcc5190cdf409";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/cy/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/cy/firefox-77.0b4.tar.bz2";
       locale = "cy";
       arch = "linux-i686";
-      sha512 = "7b037bdbe658d26c2ea75b8da80b4040b9a0c4cefc00784bb94512481de435463605c565eda38f0e958725adea11f09a9ec5a37d9513c16118214d0486db9031";
+      sha512 = "d691e6233288cca82d74aa303b5afef4a4a1084734e82403495d118ecb92a70eea5411debd63cd841a84ef0483d764973e1d79735c35e08c2ff1ff708f43d5f2";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/da/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/da/firefox-77.0b4.tar.bz2";
       locale = "da";
       arch = "linux-i686";
-      sha512 = "9752b73c59784ea54a95b0bbf63123ebbbfdfb7d2742e3418a872982c0d8198fc0450b3c33f4fc569fcd43a633cead3ea1893057b6d7e8c6ab78632fad3555cd";
+      sha512 = "e92ffc2acbff2f2a82b988563003fa36e3d27fb4981434cfbbbf9864ac61d27809f1051d7e3f9f0661c9a67eaff4e002ace1fe3c7f949989df2da12fe9d693e4";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/de/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/de/firefox-77.0b4.tar.bz2";
       locale = "de";
       arch = "linux-i686";
-      sha512 = "067ad7a8a5a4c6120c1f1be2f9b4066f1ef830e3cb49ba850478d18693c8e4ab12d54a07036d23ddf3e138837320728f1fd6bbfffed760b530d8ab6addba6b20";
+      sha512 = "6ac6d4a80c49d83b671241819d3d6aa75dbaaa484951085de09e1da26967a8034ba58b4fd895c500b5cfd90db4890ba1a7661601c3c8f81e1523a335f9105454";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/dsb/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/dsb/firefox-77.0b4.tar.bz2";
       locale = "dsb";
       arch = "linux-i686";
-      sha512 = "9f4b6f73a3966a7aa60c168c16d88382dcfb278f934f3fa485e691a6b6af43a14f49395a3f8177b4ca9802275706b2cf701aba2310262149b0bb42cf6d096c25";
+      sha512 = "4fdcfac64c85014354f5a2e220be9ba5b17257c244e05fab849628967f4233174fcf096f8f463d43bb29806a08668d37cdeb6db4b4bc46f44ad5ae15454f5164";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/el/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/el/firefox-77.0b4.tar.bz2";
       locale = "el";
       arch = "linux-i686";
-      sha512 = "43a0710f463542a1389e98b5993d1d1b35f443f0a0ccabca65ec5505d19c28311d91cdddee4f9c102b6f4a25a87e4c2c6ad7be89252f60a724c7af935e30f675";
+      sha512 = "c4d58a0d44be00fa45ef7c34ab3b1239db0fd1bd37313cf945924d8f27c155701335d9f4a859db149547675cc9061358148842d6b2c7bad2958655fbeac9bff1";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/en-CA/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/en-CA/firefox-77.0b4.tar.bz2";
       locale = "en-CA";
       arch = "linux-i686";
-      sha512 = "6717d9c590e5f06d3b02f643ad4eb27f48499ca759c41144aa5e0351e478bacc54163378faedd731042ce56ff5e8f55b2c6b6bde7768d3576b70a0abaf4c91bf";
+      sha512 = "53e213c87217b192758b578758593362ecfd9af1a30260bb064a633e9ca81a434abe75fd06e08795bb64307c94c7b2d552b56584ef3fd45a32b9a2c4febaf98b";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/en-GB/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/en-GB/firefox-77.0b4.tar.bz2";
       locale = "en-GB";
       arch = "linux-i686";
-      sha512 = "320a50b2461d617962093c1d7eea94517c56a93d6857a4d4efc4183e76f24dc9320619f9c3143c9dda017ec5e8e3d71c730a27d532bd7141c750598edbcb0121";
+      sha512 = "aeb2ead8691ef7d42a4446f22afbf3447050c7c7358765290799a6d6a7773ccf0997fcaf7d7c5f9a95f13a8a5d236be415d01c789dd1f5ba759956450bd00b6f";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/en-US/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/en-US/firefox-77.0b4.tar.bz2";
       locale = "en-US";
       arch = "linux-i686";
-      sha512 = "ea7f210807e2306d3578c39d1d58ce12525c47cb9dff3198dc9153683f8e49229e19dfd9fcfd3d76e109cda4f92392e4f9f1fac2cffbd59e6430105ebfc705f5";
+      sha512 = "17bfd9d30cd4a41dfe22701a7f77afb3ef70e04f92469e6f148d741d770d14a09252ae1b6c602ec7fd84f1abe00a0725f1bcd2657ec31ef753e66ea99b40ce2f";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/eo/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/eo/firefox-77.0b4.tar.bz2";
       locale = "eo";
       arch = "linux-i686";
-      sha512 = "bd1dbf20cbd4aadef8bafa74f308f097b5dce955ba7f2299cddcb1cc9cc9d8805e399684cbca1af750535ba0ddc939757f4d38331035e4a708ffe1c252da9c82";
+      sha512 = "3e864397b539cbf28ba91e12487ff4864e121f22df0d4ddfd63621a257bb5c172cee36c3c39aef3ce1656069a014a678236c8f5e7ca69254d9fb6ecd23001a32";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/es-AR/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/es-AR/firefox-77.0b4.tar.bz2";
       locale = "es-AR";
       arch = "linux-i686";
-      sha512 = "1e7a48ba49c4f96ff0d16efa3798e4254b7f38f0da8f51e62a4bb71c13e3f066a64c2c6d778da18b5db83da52684dc39067f6c765987d95921df2b3118de2c6e";
+      sha512 = "2519f6ced62b4c3d1d58921b895aeb19cd256123d6098d4cc1423ac523e2808513b45f8ff544212deaaf74a91e4b0335e928c24a60f71bc7a28687cd76dad03f";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/es-CL/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/es-CL/firefox-77.0b4.tar.bz2";
       locale = "es-CL";
       arch = "linux-i686";
-      sha512 = "9c7e6456459a4e2b6c7aba254afb145ca3c8efa4023f7e023c3cf326b0e0afd88149888265856e9f28179b686e1a458d453acace73f635a5fc8c90419e6fa043";
+      sha512 = "521173884ef61702b9720ea43e7cc6198ceabc3467f006a5740d1907d8c7053bcd17616f76151f21de598ee7be101fe5a9098ec471e50d66bb7c9133336a64ad";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/es-ES/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/es-ES/firefox-77.0b4.tar.bz2";
       locale = "es-ES";
       arch = "linux-i686";
-      sha512 = "95e2d89e0f94f9ac95489f8a084d0857aa5339c8257fc1bbe7c7ecba31694963831917461537cb12199fda05372e1304e6820683802efc0b4ec02324194ec2de";
+      sha512 = "900368ccd729444e96054fa3fac46ab76dd019aa6d1c40af9971ce0bd4415939d1f09036653041648c7c63e99c6d996b4d76ad3fdc7c2fb3513f7038596e206d";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/es-MX/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/es-MX/firefox-77.0b4.tar.bz2";
       locale = "es-MX";
       arch = "linux-i686";
-      sha512 = "5fc41cbecc716fb024df2d13e9fffb2b656e18f47adcb496d3f8f3d61580f97fe801435240576f1403805151c7183c208425e83a2ac56373051f0e82031115ba";
+      sha512 = "ca6061a3beeb9cfa72d525f941d8668b3808d8740dba9eede1b8bb95db2b3eba0a9c53637f0bc627fe793af8a973587117ca246a0f523d7520915f59be24f152";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/et/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/et/firefox-77.0b4.tar.bz2";
       locale = "et";
       arch = "linux-i686";
-      sha512 = "16c5eb3e9739e100dbce0eb93f209fecb11b5b024ed62f18a47b00927452d8823b77a14fac1788d9c4bca9062e85e724a78c39630694b0d692b3867e4f62f7fa";
+      sha512 = "e63398db02df61b9676860a3785830c675699c2316d2ca5deb6ecd59c3c9013a93db6c99e7b1a742d3b5e047ce8050a40a8af5da5e4fb80e13273acb6d778fa2";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/eu/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/eu/firefox-77.0b4.tar.bz2";
       locale = "eu";
       arch = "linux-i686";
-      sha512 = "0352971bb2d43782052f20341f8fff0f6e919ced7909e6a860648e9772101e5f79bfdf0f912647d3593a0f6dc9dbe84fc193519c3b24ddcd13742f01ec59d1af";
+      sha512 = "c72806b00760512ce8c688d32e84c5620eb823591fd9d125bb852c49a9c0fd92ae2ae548c69c048091c6c34b8287777b79bbc9f9e08685daaa013e2982bbbe6a";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/fa/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/fa/firefox-77.0b4.tar.bz2";
       locale = "fa";
       arch = "linux-i686";
-      sha512 = "4856a0b482dd0676cdb5d46de7bcd96a4c9aa61bd976f3b46205019493b8933c78d7b253c41f4c2178e2f79b000dea8a9cf13e1fc7a31a5242432e1c9205d445";
+      sha512 = "64646dd1a33a82cfff9f6764580f6db1dd7b584a64bff54cdd2774443a7e03d6af06e177c10d6f766aef720105d895eecba7274edf08bd81107151c0ff44d763";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/ff/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/ff/firefox-77.0b4.tar.bz2";
       locale = "ff";
       arch = "linux-i686";
-      sha512 = "e85757478feafe009085ff55492913944d5d8490426f93cfca481cbd97842bc3c6dbf709e17c372b5b51b14fea3b057415120b6fe145de928a108c7464de9af4";
+      sha512 = "f9e02aced47dc24b3503266dfc95b6eb91f2337da2d7acd4468a9e7df49513ce849c42fe32568368c991cd57e4c61a8a9f467883578f549e10387ef7e2f501b3";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/fi/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/fi/firefox-77.0b4.tar.bz2";
       locale = "fi";
       arch = "linux-i686";
-      sha512 = "f479d48fd6176baf30b0d648120669ba47ae2ec5d681ac6b610d6f0b0a617a0f259db863966625376b63a6b871d56049adc500ce8e8e0e27da3520a953bf1736";
+      sha512 = "fc5c46cf2b521417c7e81814f60bd23b1e94facb98a5891b3e5ae00a53ef5d82908656ff71b585876caae5f40c1ca961fb252fd62d55f12393dbbf8cfca1c081";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/fr/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/fr/firefox-77.0b4.tar.bz2";
       locale = "fr";
       arch = "linux-i686";
-      sha512 = "4caa574275e5c0756ae787e73398f73a2702b36d4d3f49d3a3dfad8cda8393cef24ec0375d65d0cee4f41be8fc94b5419a3b613dda287d884f8e7b6317e3fe13";
+      sha512 = "31fd922ffd091a070aa77c3ec81d5eeba622b4e45c3e4e10c01cb72138b4f9d9a60d0fab9d175380eb020b331b7d5c6f0d00c222dbb9a600f4a4fa63cb1a37f3";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/fy-NL/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/fy-NL/firefox-77.0b4.tar.bz2";
       locale = "fy-NL";
       arch = "linux-i686";
-      sha512 = "28d31bc60979c84d874f444555e6157b906b9d34399cb87608099e67127dc7480d6789b855c38615b075f5b07f8a6b222f04dd99e5690ae36d56490953135149";
+      sha512 = "932da4575a2959ffb97e48741b032c9b3c5a2265fd8ccec549993f80f25481afd0fa57f76a61588c8673d7b618599fe65aa30663438c0638b08a3f54e0726da9";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/ga-IE/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/ga-IE/firefox-77.0b4.tar.bz2";
       locale = "ga-IE";
       arch = "linux-i686";
-      sha512 = "b83c50b728bb1e4febc53ceb3a4fb8a6589751b5ef77ef81f03941ff33d3e289c8986b501d95afeb56feb8f94be7d9a7b38e5330ca359543948d762e71402f75";
+      sha512 = "858b351e65d520d036b4577cbfd7718e19e282d20f01e27914504d3f857316df14e166e3c966531b51783f7b1a7691e956681214d507272a8eeb3abf2ba3807a";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/gd/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/gd/firefox-77.0b4.tar.bz2";
       locale = "gd";
       arch = "linux-i686";
-      sha512 = "e1b2535e07364a29cedf36047b99dffeec8937b775a247b605532376b3a43a8c0037e2cc9a6a461a9b68e00eb67ac1d337bd40ee7110ce9890cf862dde3cfb60";
+      sha512 = "a13c142bbb1f26fd0f7c4089b2b10b107f436fb8a62fb78c6b701f5899387be1fc2e97ee7150ed8c43be8079f49d2fbb2ec730bd4e3e5021b0babd95a30f7910";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/gl/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/gl/firefox-77.0b4.tar.bz2";
       locale = "gl";
       arch = "linux-i686";
-      sha512 = "776e2fb5cd75a8f5dd1e6340af21356141a24be87eeb6968ca926cb3d3aec1b48adde0881a7e4413a83fdf45f5caa3e829c0ca1754cf7176eebf2b9e3ccbb02f";
+      sha512 = "3f5e382e2e136926b6035ed5ed0fdde3f0d92bedb1536c96e687f961d39be12faaba47dad6d1287382aba98bd6d416869956b0d1ce8b45ab2236e3b1daca5d45";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/gn/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/gn/firefox-77.0b4.tar.bz2";
       locale = "gn";
       arch = "linux-i686";
-      sha512 = "bd3bb0d416557c94a57c8b364ad08ddcc1885bf55a2435f5a2f74f5af1607a828795fc68027a470cc95bf46d553d84eed1c0af3de1ae9d72546587b486a1bafa";
+      sha512 = "8f0e6752735b5f4dd53db277d2e808099fa27557ecc931f27964e6cf1b35491f23fa50cd08993ae6fe31a1c9bb9250ed177a1737daa68531d2eea74fba05b73e";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/gu-IN/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/gu-IN/firefox-77.0b4.tar.bz2";
       locale = "gu-IN";
       arch = "linux-i686";
-      sha512 = "b789f7adc37302354f797988e052957fd95f270dce838352636a367e03475ea92a740ab5ed49c9561eb5e90b106e38a767d6d3b4e8f1b3f07db7dada400b6aa6";
+      sha512 = "9bab8e9f9b48ff5a7c493ba400bf3730cc1de32fbe3c2a34221bfc0b13f3f0f42004ca15be07d9a057945c16dde3f7c03dda4f5e046a1fc7e381872acc63e0f5";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/he/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/he/firefox-77.0b4.tar.bz2";
       locale = "he";
       arch = "linux-i686";
-      sha512 = "afbb11407ee19f4d3846673c451848ebd4efaf5795d1f864871c57f7e5d36d26e38c7107e326c5843109f89a315cbc38f25df1622f97d6c355f824d06986341b";
+      sha512 = "c64dc4ddbcd3ca74fb67a70f8b5f48d3cba38ede284b34a742a1fc801e54e33dd3b7f14a1abc8a312581b90b73bc695bdab5ff94355327392fa85e47b06c80c9";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/hi-IN/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/hi-IN/firefox-77.0b4.tar.bz2";
       locale = "hi-IN";
       arch = "linux-i686";
-      sha512 = "03c32d07601cf4b98d02495baf97b70a38a8e82abc8685ed507f0c9abb907468b1e8b8403b2272c9c06ea8b0cb020bb330f70f8abe5b5fe0c757fed710c912ce";
+      sha512 = "5528ab5d5d23672b298493e68f82dae81aa677ba84b06fd28f3f8de6d4c4189736b2c8fcd9c7806e116c5d90c47a06fce79783ecbc6cadf5ea3fe06bf804222a";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/hr/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/hr/firefox-77.0b4.tar.bz2";
       locale = "hr";
       arch = "linux-i686";
-      sha512 = "47c923096c22e509063298e9229f3b74df60142aec4296d7008b5e49c69ee9542915e639b52ef8aa65a7ab9f118d1d23117874a3b717b37930d8a988386b6ae7";
+      sha512 = "78c7da4d779b751776e4a2cbc42b6fc4557c677748002b06086be9e4272a2bc4c1ce5d5c005de6c7df1c55e0bdfc46dedd0d96034bc748f0af0ecde392b4cf70";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/hsb/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/hsb/firefox-77.0b4.tar.bz2";
       locale = "hsb";
       arch = "linux-i686";
-      sha512 = "2e2b3c390ad20fef9860c4e3516a32a66b091e1f60a0dc71916172de3a667cdeab3d712f8f2a5baef8857da3d9211fb7bea808b975cf3cce1920e8ef2d73614d";
+      sha512 = "42ce0a1388e7a28e67fa54ffa755a165731a72b78b382da3c4104977f98c801568c7589990aa627755745bbaefbc039dd533549553964184079b9d88685e5f61";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/hu/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/hu/firefox-77.0b4.tar.bz2";
       locale = "hu";
       arch = "linux-i686";
-      sha512 = "4c5e5fc5e859751cfdbe1eea6217b92dcd3bf2a30b4967965d0242de72deb6d497823b0d17c170be1e7113a15f9d607a6890a5283c47c254ef2c94022397b977";
+      sha512 = "c286e5c921b278c202523a1d38dfd22705e9ee6bbdd1fb972e27fec8013441dd871734deb55ad04922d008884a087a4dcbe7861e8b97bfb72338ce76c93bdcf4";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/hy-AM/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/hy-AM/firefox-77.0b4.tar.bz2";
       locale = "hy-AM";
       arch = "linux-i686";
-      sha512 = "6953bf0ef7dfb0b703d4aa1ab9c26b85fc049c12a04d669121e9e98005ae870d92df9ce16bd567aa1586d02162ee94fd01800d4d291f5a0c1b6e0cfdafd89c8f";
+      sha512 = "d1be37810bf2d315c03faea66f1fdb1e76fb0eb105f9ff10f7cd4679a7d28781ff91eab5b1c9d0d48d636a3a4a4422a081a5b68e5a8103a3c8db1b3b46c37538";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/ia/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/ia/firefox-77.0b4.tar.bz2";
       locale = "ia";
       arch = "linux-i686";
-      sha512 = "e7bb763c2049dfb8081384059313e977ca44eb3d147caa2fbba755e288e45d6ee5e47b6aef1267e23d4e8c6a625f9dbdda7b938a9183a7012b3d943b857645af";
+      sha512 = "d0fd3130c9811f5331f37eae375eb69f445e49444dfaa7220418b86152fb3859457edb45cb2aff22a8cfba77f54829211a74b1bd70ab1108bf7f1f5778706d78";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/id/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/id/firefox-77.0b4.tar.bz2";
       locale = "id";
       arch = "linux-i686";
-      sha512 = "a4139cd488a85cd70e595bcbd3f8fce96fdebcce2c61c04c06b70ea0f2a99348ab69590f1ccabbf803798952fd436a30bf6c103beb3006ecbd14f70d6c3ecf93";
+      sha512 = "bd1443709d086d6e7f6f9b55b98df724ef910e0cb34d164208edbc465b09ec351eb16c42397e711842780cbc1d4aaf088de4d208cc49365d161f4c934c1aa230";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/is/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/is/firefox-77.0b4.tar.bz2";
       locale = "is";
       arch = "linux-i686";
-      sha512 = "e485e4b6f5a8ae5fda9be8ebcdfa102bad2c55ccee6d9dfbaf2778f92c68e68133a26a599998e134314186b296df68fc0dba7c849a109f699d3198a2c5a31001";
+      sha512 = "21fd7baae6e43ebe2ad1391861d4ab746361c0b7b37717cebe7b1eb2522b09fe266088013ff00e63c1362cbe24805841742dd2574255449e82e4ab2643b92174";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/it/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/it/firefox-77.0b4.tar.bz2";
       locale = "it";
       arch = "linux-i686";
-      sha512 = "032e3e3b854a0be7ace835d71dfa864c0c84004c87ff09314615e633d64011f8676118ea73797b725bcb1c1e079fe632e16c15eeedf78602201c7ed371222e2f";
+      sha512 = "fae32b59220a1bc302b61b5b7a7aa5f53a2cdd836c2c1680bbea9840f98ecb955adefa4115a5b45532d894f93ccd0d85d777fe747eb386add211e0a21b9ca4c5";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/ja/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/ja/firefox-77.0b4.tar.bz2";
       locale = "ja";
       arch = "linux-i686";
-      sha512 = "dbdf163abdde2bfc22f5574d2be4e3daea52c7cca394a9b0f1f1b8af19c65593383a112a2fc7dc55e224ea6f5d63537f03be8d2cf02fd3d3566963bd0d51d204";
+      sha512 = "c42cd94705bd7b4c12250b56f9f6cc11e772d6ca0a12b41f2c9aec27405b069778a07ee1311ba38c509ce98c645d630c6fb2e7815b9cb7a097e7f35e5a760783";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/ka/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/ka/firefox-77.0b4.tar.bz2";
       locale = "ka";
       arch = "linux-i686";
-      sha512 = "2cd1446890227f1ba4d7f50ef778731b350f694646b6cf33e1407325784b071db4bc2fe43eeefef2ed98ffc5353538d42df48ff8e546f4495a366d5acbc2aace";
+      sha512 = "eec9327f4c4addd1e0b2de53e5b41008b4ce1b9eae82b3c7f0219ee0045197a2d5af2fce07cd0988e65024bfa983d13f755f0284b26a7ca3cf821ca3ca7e67d8";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/kab/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/kab/firefox-77.0b4.tar.bz2";
       locale = "kab";
       arch = "linux-i686";
-      sha512 = "87c131e32ad46194175e8ca8061cc1399813b2259c9c3e83e612c74bac27c9364cbbc63860c283eeb8416e3b108297ced4a1d9755c0a273c9143cc6b468f5cbc";
+      sha512 = "33d095b1cad9d9f76ce7659f706404867bdb2e809477bff07781e6724288c9adf1e687f89885ca3810f1c4c7b0fbe415ee5ebd991594bfaef9675a49b8ea579f";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/kk/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/kk/firefox-77.0b4.tar.bz2";
       locale = "kk";
       arch = "linux-i686";
-      sha512 = "6977a2478623dd8963121a1cb3da0a8669d1cf17357ed85475f61384a9e1ffc2c1b4286b3d7150386031786e365c33c188cded495036012a63dcf2db44e19d50";
+      sha512 = "b34568bd6db6647533dc610bbca224d7d121cf472402cec93b676968b6f3463dec57911129b18350af0572c83ab81c6bbe500c3a2ef57f7de522dfb568fba125";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/km/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/km/firefox-77.0b4.tar.bz2";
       locale = "km";
       arch = "linux-i686";
-      sha512 = "4893ae9bb4695b227a6906db91c1df7997c866953ae3960a334856f9a1c99e05937518ecea2e59c5bdf12a4ccd3e644ce328e99294dae53d7a9d9a9f5e2e483a";
+      sha512 = "324f4bd2640f8ad4e9ec33c8119870bcd4b886c8c6a70f850a41d2726707f3da477c859ff8aeedbacba282013a7d79afafa0bd082277a560d51fe43bf17fdc51";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/kn/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/kn/firefox-77.0b4.tar.bz2";
       locale = "kn";
       arch = "linux-i686";
-      sha512 = "eb78a32ea736f139fe1c5cf0a1ae59df33272c6078e643a571968d0a5e4f3801c280aade938a5a714a7695700dbd2db84116f6e5ccbb7362d394ee929a2d9efe";
+      sha512 = "9c72ed016cc5b07ec59edbbe5868726fc2c975d3a21697e1c50de164daf0c300573053d9faeffce07e1d6e9698e0a6746317c0126b74ef1dff8e4baf35028df5";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/ko/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/ko/firefox-77.0b4.tar.bz2";
       locale = "ko";
       arch = "linux-i686";
-      sha512 = "3bc572b109fe9c5b14cb94d7705ab7fa972a99e914eabddfbef4901e5be9f058ee6412c59b2173fa0620166612c982ed6bccb1f4fd684189845a5446c93364ff";
+      sha512 = "facc9f4802d2ef77511d674fe7fc78f99f4d510fdebf171f6f9ca1c525f4907a941a687958f9d4664316cd189b2604a15f31fce3132dd18108de4ccb2ab975eb";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/lij/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/lij/firefox-77.0b4.tar.bz2";
       locale = "lij";
       arch = "linux-i686";
-      sha512 = "9364ab431f931727157b0722ed021736bb8a2771a01fd8e12e616c02d7ff8a2ad23add11ea720b1d462e727df51c985b5fcad908307af04ffb57af5d25674c24";
+      sha512 = "09259232515230ddbc9885c82d6fc4121c30f4bb3c7263dd7023eef8075276f9690d668aa377232ac4b30e04fcc52ac098f0db48faec66a277ea3edb709c3403";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/lt/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/lt/firefox-77.0b4.tar.bz2";
       locale = "lt";
       arch = "linux-i686";
-      sha512 = "c2ebacf0d93c38d51d16cda493aa1152f8a682aa41b7f6626422596f21038ae16d3419873dd253f60f59971486568f3a71420df4d2c503a79aef80ec413adbc8";
+      sha512 = "78d892d0154f7241b86ceeb2502dece53fe6b49b78c7023b94f9d409ba242296dd2dcdf98134427a376690ae0b32e0af99be7b133ec1e279208e126a88dcf255";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/lv/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/lv/firefox-77.0b4.tar.bz2";
       locale = "lv";
       arch = "linux-i686";
-      sha512 = "a1e0962bd4a10f1c1336650e97ce79fccfba6e752e2929156f60ae10a9b3a9e74b9e2cb8c265d7b1c242b2a34ec52f2368d07777bf7c687dbdd7914daae55c6c";
+      sha512 = "1bb7bd1ccf80935ba86231ee80996a10414dcefa8811bc278dc68bf7bde10eda00ee7cee04ae1fe669ea2e87a68d2f8d85f317d0d26844d20e4bc748cba7880f";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/mk/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/mk/firefox-77.0b4.tar.bz2";
       locale = "mk";
       arch = "linux-i686";
-      sha512 = "e6b4cc5658ffdcc1a52979845abda4870917f8d036588daf1c1db93645696c85cbddc8a8dfcdb6f6166c43276ff52069c3c4289db38e9e98e7592b0d83fe3d08";
+      sha512 = "82c284435208397983dfe2ad600e8d1e4b8d2d5026985b3204612c5f0cc77b817332d4044199adfcbb624c907130fa184b6e3746d29e938201973b5a8098d1f7";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/mr/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/mr/firefox-77.0b4.tar.bz2";
       locale = "mr";
       arch = "linux-i686";
-      sha512 = "9d4cad2c1b192b199ac9a7c0ba233c0096546de7be31a21c4ee5789c82fa8fbaa5b9c5a37ac4001ef9bd774b62f57d33aa5760fbb0ee6ce60000f256e91f7054";
+      sha512 = "89e82c197e5bc3b9263d61590d7e7605282ea81d40746c052ad35afea10ca38ee414ca211d3b08e89d1c258e14c0f36e24ccba459adad4fdaac5bb9f8e3c740a";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/ms/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/ms/firefox-77.0b4.tar.bz2";
       locale = "ms";
       arch = "linux-i686";
-      sha512 = "56d8a03ac84fab825c387ce84a45efd656abae43f9ea965ee45a09b417bb2634ed1f7fde0874294cb09ff3e3789782df7db19b6fce4598073a81854a91a6f800";
+      sha512 = "01e3fa5d6bac393185251c9f14e63d03841743d3693e2de8dd76b128dd793e916f88af13bc9f7fd88b6fc317b6508b57d2626646b8eefbcc779a9f8d7900ea8a";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/my/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/my/firefox-77.0b4.tar.bz2";
       locale = "my";
       arch = "linux-i686";
-      sha512 = "a9768618490611f5073438986de4265bbc7bf3a2613f4314b78533430d1f830f83b7929c74d431d8bfaa2ee9d5ef64b189695ac838c52c5ee6dadde88d3a3606";
+      sha512 = "b4624f7821d81daef7e6f236debbcab193a85a467991768ef2fccfdafd43a3fbab8212c2337d6e0a5392cf679810d4d5357da40e09c15ae7d222efe3460142ee";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/nb-NO/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/nb-NO/firefox-77.0b4.tar.bz2";
       locale = "nb-NO";
       arch = "linux-i686";
-      sha512 = "4a413a17a3796f4ba4b0b783c4226419f7fb800ce4965288129cae2f1f087a11226376764afe51e09c57a23a85df762bbe833d167a13b6c93c22fa378f0ae47d";
+      sha512 = "33b660a8b3f87667c1aad968721ca49ad2025849a9fa5c04439f9c25a450b963f948f4410c9dedffacc1ef8c64f60c48924976b0afb1931e1cd1a8f3d78e76f8";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/ne-NP/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/ne-NP/firefox-77.0b4.tar.bz2";
       locale = "ne-NP";
       arch = "linux-i686";
-      sha512 = "899e26c0ab61e7dcd4ba97b4df082b13fd93d07c22e849a02dcbd887f870df0a6de4b05517b200a4917fda6f7cc83d7ff603d8e0bbd96a39ff016adacb669c32";
+      sha512 = "d0208a7e827bee00010b32155f0624acaa9c17401c43db957baf6081ee1e08445b03638601edcae60ac4dd0c3377386aff867b21b7fb5b59dddefc107ff704e5";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/nl/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/nl/firefox-77.0b4.tar.bz2";
       locale = "nl";
       arch = "linux-i686";
-      sha512 = "59b6885bce4c6cb95288e1338d6df199e8710313bd569dcbfa2cd2029b02bdfee9e28d4aa11f561765ef9e51d982a999d689935e18fbdd0d60d8ec25cf4544e3";
+      sha512 = "44dd7691347c9d42eb7cd65df64bbb59a46d73307ab9cbe14d015ff8551fa01b06d3182d96d1f9aa7375eb78156e5e82a747786c5870876732793c22b5aee261";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/nn-NO/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/nn-NO/firefox-77.0b4.tar.bz2";
       locale = "nn-NO";
       arch = "linux-i686";
-      sha512 = "40e62963d39f0b23498a438c3ad184d0367cdceff9a2674e565153c70bc450992d11145e5f651bbb53f389d5a74eb3d7413968c608b7d7650e9d553ee26d5cb7";
+      sha512 = "fa1113a403d98e34362ab77b4039db05e12a3dc72dd00c4df6be596d0a5179f9092d7a559ec6f774a39d02fe86a41252e5fa9f804c48b9bbe8bbfce54e73294d";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/oc/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/oc/firefox-77.0b4.tar.bz2";
       locale = "oc";
       arch = "linux-i686";
-      sha512 = "3ea480ff19ffafa1812069ef7dd1ff1852b10abf2ec4cc094912173937b82c744f29f1480de2e95dc65ee1062a766f0ec33d234e3e3d714f49972458a09705f7";
+      sha512 = "2c549202784f7f7b19e1defec6a57a94772426b20b59426f988b9d00294073cb2324236958b78fc8bc57b2ca9fe480b3dbfdb19916f917105504d2b282e7eeab";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/pa-IN/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/pa-IN/firefox-77.0b4.tar.bz2";
       locale = "pa-IN";
       arch = "linux-i686";
-      sha512 = "8a13731a6072abb0c34241f206898fb59d91dc26eb3f4c0627d2aee2e6a53fba8b3735d8f5f2b36dddca9609ff4c1d9c5d441c350e9164aecc2ce9a69b1f0c5e";
+      sha512 = "c7ec40c7614c12ccb2671330f77d02fc013744a33247f42a72669c9b943bef61aece93d184c42076e29f440984551b6f92806ded3a4b35550030a1578b04c89a";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/pl/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/pl/firefox-77.0b4.tar.bz2";
       locale = "pl";
       arch = "linux-i686";
-      sha512 = "853bd27d468111e512907ca3226f399ba0be48c3332836342ff15b4a8bc4e3253e31fe91a31f462863f9a6559273ad6693f1bf65a1763178aa3488185779da91";
+      sha512 = "723605773c6f40c67f0ac5940abe893d6e0ef913ccb704446adff60a58fd2f056a0ab4bedadea0ff71bb573ed6bc81f5d0bf37ccbfacaba5544602efd25e6f13";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/pt-BR/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/pt-BR/firefox-77.0b4.tar.bz2";
       locale = "pt-BR";
       arch = "linux-i686";
-      sha512 = "d70bde7178c6ce76eedbd8a8e33617ddc7e7271aff41afae4d190e5f28bddec2094c1450c3782ae7dfe8ea7a6b844d50602e27294454946ab5c65a44b3553f9b";
+      sha512 = "11da5799a43f17a7d135366dd15c73e2ce23e3d22c12ebd7bb8a7279c548f0fef584fff9ac94506a5461edd637a3e01200d0ca25348f9b726d5be77fd9e0d565";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/pt-PT/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/pt-PT/firefox-77.0b4.tar.bz2";
       locale = "pt-PT";
       arch = "linux-i686";
-      sha512 = "6e8e2f7519e88809dd38d694f5a293379af1529afe7fdfd6f19e09e240bfd184291720ac48db382308c8d79c38c955916c57bf88d85ec2d220de7bd872954f43";
+      sha512 = "10b87591ba30357b06ab842598e8a5a65f4abef67b714212f6edde4d3d50f04022b3c0766bb3149e9edec72911b39e1ca575077e79ec5148994174990f4bcf8a";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/rm/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/rm/firefox-77.0b4.tar.bz2";
       locale = "rm";
       arch = "linux-i686";
-      sha512 = "928018a321f1c0b86d13c092a5390652fe5d13bc63ee19274b6d3a107e2c5157fc969683e59055a13798c5982c75e02ae0e5cb40f5c94203a052c7898d1ad607";
+      sha512 = "25c4923e8e3fd7c25424afe7a1c34f854906b59498369e162ee66d889762ba3334f66d383742b5d69561ed2b571564ad5bca7c112e8ba3c7166e108720051a85";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/ro/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/ro/firefox-77.0b4.tar.bz2";
       locale = "ro";
       arch = "linux-i686";
-      sha512 = "b2fe56c56cb25471fd7cd40d9fbdaad10d25438b94fdffbbd81ab93a7340befd1678d904a3629a28c8db6fa10d969243c27b003817ef3c9b38030d6f43f39f9c";
+      sha512 = "e33aa49a37a1980aba3cbfcd31b38c67714c6dda08eb86e4d13384f9b759cb0da7d45879a7bc0465d6d0f3f997f1f37ca8cd3a7076a0862b16de8c444a31378a";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/ru/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/ru/firefox-77.0b4.tar.bz2";
       locale = "ru";
       arch = "linux-i686";
-      sha512 = "bb4745d61f87f6e7acae842be9068a7f7b9d9da3c44d2d32a45c4d4a0dcd127e4c98bf5c7cc9ce03c9dd1782e4d9d03f8c1c82a6008a2b9b93b5ce380020d98c";
+      sha512 = "0518539bb611d752b3ff0e6ba6e0bd9c57ecf848c7e35b02711816174b3404cc140e847e4aca1e3aa151ef207bc53d6757bd634164822b513fa90976e7cce4a2";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/si/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/si/firefox-77.0b4.tar.bz2";
       locale = "si";
       arch = "linux-i686";
-      sha512 = "efa44e8a4e69d10feb35385ee01b171d08c46feffea0d74ea8ee9b7cf21a839b2cc43ff138752c50ad43db1923b264495b63a0d46b5b2e579c3ba61b6bdf3acb";
+      sha512 = "0d0ea136da8984d822f8a9f6432f3dd7adeb7689e4e65cbc1cbcac2c10230b642a958b2bb632c00891b8e6ce467fbd313472e7b37b7673de82463354275f50ec";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/sk/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/sk/firefox-77.0b4.tar.bz2";
       locale = "sk";
       arch = "linux-i686";
-      sha512 = "3f9e63ad4c1e8a4f6bfac97925e189c9b3888c2e952c1801e4fcf935a246a294f9b088eaad6c18bf7dd93c136579529605bad6bcd95fa7b68c89a0fb087a44f8";
+      sha512 = "5544b8791df862cea1e0fec1b39b659c395fdbd1d21c72f4226b4cd6a99bc4dbba6799b9d37a3a8cc91229a54b2b91517f8fb38dca770d1c69ac2471e03eb0ef";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/sl/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/sl/firefox-77.0b4.tar.bz2";
       locale = "sl";
       arch = "linux-i686";
-      sha512 = "79d4a1aed3c9afab1c1847ed4365ab7e99d0982fdaf09d6d9652b9f95ce3c32b123b2389a1a9d6486e6141953d25c06fac0a06156bff8c2eff6e295c8f79c28e";
+      sha512 = "e8e81467f132dc07286a8dddcdfb38a7fdf03abdb098a2145a8273287bef06264904e0c379a0fb90f6c77365716c0890fd44663a1004d77d2b0372fa888d183c";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/son/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/son/firefox-77.0b4.tar.bz2";
       locale = "son";
       arch = "linux-i686";
-      sha512 = "5faec58c78ab2acb1fb5f3aa3aabdb9d5ad9df6168215f818967bc2b3575aeee1428ee8354aabfb36b37ed66137f8ca6b2ce9ce5fee0075562c618fc3cfba9e8";
+      sha512 = "28041383cc3e0e6a207bcc1d774e7743abfcdddd37cb5cde13fa6a0bb8820489252a939f28105888d03e0d5fce7b6f9dd9e325208f1c890ef6eeb7aa2c41eb69";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/sq/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/sq/firefox-77.0b4.tar.bz2";
       locale = "sq";
       arch = "linux-i686";
-      sha512 = "32c67a6ace809219fbd51775c421fa6a68e29bef9e908678b43b53e1bffc85d8bf773e2a5b9a00861b0a437d56ee3ad5ff1cd1e84504a48816cf74a69240b851";
+      sha512 = "e24531c349c1b6ba966c965358750d6ee7c34450bbb2253e210fc65067b66b62fa84855efab7dbb483ad5b4e691a40e4e6fcc2711309714014d1b022e45a9820";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/sr/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/sr/firefox-77.0b4.tar.bz2";
       locale = "sr";
       arch = "linux-i686";
-      sha512 = "ea3aff47c7e428a445aea0ebd7fa98e8de3a41dad208cea39adcad84327d2181b862ecd977e9c7a6aa8fb21cc99ada9698be67c86c5a931b1b41edafb744450b";
+      sha512 = "471b6ffc71db1d0d689a9779e82852350cff950660d6de181451d01c9c70022546940ba1c89b7a2df84de654930872154e1032f280efe450559355e4b0919f94";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/sv-SE/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/sv-SE/firefox-77.0b4.tar.bz2";
       locale = "sv-SE";
       arch = "linux-i686";
-      sha512 = "dcef09b5dee93167dbe6bc87d1fbb6f0e472db6471b99815d38532f6d223ac7a12183b323b5e979fa7943e4db1fc25b48760caf4540afa111f9dfd0958568767";
+      sha512 = "42aacefe7c0e43b4eeb2b688c9bd7ba714a215042e99326f64bd929b8a7659eac96a80568988d8e1096b66ec9180c1dc5036a241c313ae6528fb64264c41bde8";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/ta/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/ta/firefox-77.0b4.tar.bz2";
       locale = "ta";
       arch = "linux-i686";
-      sha512 = "598e3169673ad39832fea1afe0c141070795d54636846b18fd7ccb4a9e66575f779789553550552f9a9786ebe691afb10b81f0d0ba127242827e2d11f941c115";
+      sha512 = "75a42286cf7da96ee67a5f65cb276f9103af5d67b534344993d89ceaff69f01f0a67c222377f2bef8b4333f7d78ea322594df6dc0e3604f0ee60573de37fa225";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/te/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/te/firefox-77.0b4.tar.bz2";
       locale = "te";
       arch = "linux-i686";
-      sha512 = "a1501c3fe46adc0d29ea098aba2800c71f6eb14b33e44a367e33f5f9c705357cad8445e0980cc758102eb7c01c18a79f3007cfbd8d1b9c1ae9766e0e793ec3b3";
+      sha512 = "a71710c76dd83ad892abe76c878a16a5bea42425c09ba7665b1b5d9c84782908c2998581ac9aeaa1043a88dd4659b08d51c30ab58887fe431e4772669eda7eaa";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/th/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/th/firefox-77.0b4.tar.bz2";
       locale = "th";
       arch = "linux-i686";
-      sha512 = "1bf0876237e5c8eea321970f86c3878770a3c54c7cbacf67bfb75904fd270ce88252d9844450086e00758cb2b1a0e1db40394246cb9ef8a7018c76bba03e3850";
+      sha512 = "6b33cd364c2c2b33ffafff23d4ef9460211ec942ecfba1785ff194325d0ffe29b68a3eb25196c18414eb576e0971aaef2cc65d8aa07d0cd8719d1236814aae8f";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/tl/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/tl/firefox-77.0b4.tar.bz2";
       locale = "tl";
       arch = "linux-i686";
-      sha512 = "5a0f3514e196803d7d6062cac1ec75342ffb49155624a0035eb49ddcaf829dfeaf37f7e26997b31cb85b9e43ee21fca9f7129ab6bf4a065fdade9bdb06573628";
+      sha512 = "0e39277c79e9e059ce428e414d5893d119fe53dc398664fd574923ec3899edd28f70c7e52cf8468e812fabcad181f61be47e42e8586cf30b331061650277f65f";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/tr/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/tr/firefox-77.0b4.tar.bz2";
       locale = "tr";
       arch = "linux-i686";
-      sha512 = "8b81e0479b60cad9b97f2108745445f584986fef5521c9ab88bb6ecd48dbc9a989b906122fad29c755dfbff859719c1c9da34452383dbf027d69288a32ea7af4";
+      sha512 = "230c193ca5f7f0cca0f886df73eca4ea2bcbb3c9120b2198477397fe3c798c96bea29078ccd7f6d75176e0a9cf8bfe0d917c0365b3f8f366a61be2a45dc1fa71";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/trs/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/trs/firefox-77.0b4.tar.bz2";
       locale = "trs";
       arch = "linux-i686";
-      sha512 = "9b3d99608d163d860d0b123eddd794a2d3b44866e6b92bfc0f06c05fbdb59ebd1ade970850e5b1974332424886edfde04861abd1d47868e60970826846fc5b31";
+      sha512 = "f45d5c450b5ce0c4a5cdea19adf6a26e2840847725d6d2f46d5f4ecfda15944895f983ebbc14b28fb43f3fcb8a6d9ee951eacb790cf225ab12a6ba005b8037af";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/uk/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/uk/firefox-77.0b4.tar.bz2";
       locale = "uk";
       arch = "linux-i686";
-      sha512 = "f056c542bd5b83bdfc7b2a8d7234d40b64e88063208ee4b0b1b7b27017ede66b8acbbaa9d835a6d2667a321d6b965002bb87b68e5aae0eeae27aba8dfc87164a";
+      sha512 = "4f293f2152e0a47eb67c09f0f024211e0a1d2692d8c7d6a9a340bf028c68434aa79fc5a2919e865b0e74978fe8c70b0dcc6310d787a404e00d180814b0474234";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/ur/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/ur/firefox-77.0b4.tar.bz2";
       locale = "ur";
       arch = "linux-i686";
-      sha512 = "a36a8c25ebe88fcf086fd476619a657b1ff26364133d05b32bdc13cca81b61009c4f1afb760bae961942ed1396b178c2eb3cda9add8c6b502353a2ce8c486cd0";
+      sha512 = "cd1519f49cb2442f2f48bcb15efd509bb1a127e77d389b9f1d00bd1084d4812a1e0e6de375461a8e16d0365485e8308d070adbd144e8337b8354ee0d8a72e835";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/uz/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/uz/firefox-77.0b4.tar.bz2";
       locale = "uz";
       arch = "linux-i686";
-      sha512 = "d07515f921caedca18f7661fad83ac772369a2f7f99d65fb827a0236818fd8eff211dbab90aa9525a6318374b1a2f84d8099667d1957f21c30e9dca35f97a111";
+      sha512 = "6e627ef6d57baaef48d164f72f7987cf91be59d85ca84c9971a658508b7898adf096a0a67fcd106d8113537a4f35bbda9119fa4ee298863c46d96caec29d0322";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/vi/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/vi/firefox-77.0b4.tar.bz2";
       locale = "vi";
       arch = "linux-i686";
-      sha512 = "de51d63ce79c249496222658ebbf53fa656916a753e6305d36047a99879b25e17a4ea4ebce1ccd07141cb507a7501362d0bb556aae97d115686d0d38db7742ab";
+      sha512 = "08696825bdb6b7ac02ba5cc3d0cc3ae4dc6189d35d8d90b1378e5522b7eba52cd20a47a9951676eb853b3a04840389f7835776e72bda47d716d480b64cc91c12";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/xh/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/xh/firefox-77.0b4.tar.bz2";
       locale = "xh";
       arch = "linux-i686";
-      sha512 = "b01037ce68d8147dc79aeb0d540fe22a06d89ba5cf804951d16af3a896f592a00be7519b184de2f3aca7531d3026f78283b9f6b409c24031faf4859e92bfd1bd";
+      sha512 = "4f3410b435e6e9116b1401c333c211fb6932a4db9111251cbde6acfe8da9d371878581b232c34af27f9a5d063cb374448c8dfd300ec5d9001e6bc4da227c7579";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/zh-CN/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/zh-CN/firefox-77.0b4.tar.bz2";
       locale = "zh-CN";
       arch = "linux-i686";
-      sha512 = "0e6088a9b32ec76410fc45fc1433c514b1deb9fdab7f5249bd7ab3e1db9e0e5ad4294bffbfabf2f665bcfbedf8234ab64192ee50b34259e4133d7d035f6f4ff6";
+      sha512 = "b44cb34fa3569f5ef30c476707aa4b30f11c2a5f083550fa5149b25b63bfa27aab9dc0a9b146b1f3d620037c1aa08fdd8d54e3c45865fab57924e8fd3ad4adc8";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/76.0b8/linux-i686/zh-TW/firefox-76.0b8.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/77.0b4/linux-i686/zh-TW/firefox-77.0b4.tar.bz2";
       locale = "zh-TW";
       arch = "linux-i686";
-      sha512 = "82042857b33d2dd642c8d6404bb864c79c2ffd91d2f8b342f39d9389e63ca59738b0083f192b607a391cf2fadac056760fd07c2b76a74172118eb44ed5724a1b";
+      sha512 = "34f3de148a077bd3b4bda61926664745042cea245ab4a8bfa0dbef498c717567513137da082ba2f46545c3b536a95312ffe0bc77f8ec8b89294300a4b0d47b9a";
     }
     ];
 }
