From: "taku0" <mxxouy6x3m_github@tatapa.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] firefox-bin: 69.0.2 -> 69.0.3
Date: Fri, 11 Oct 2019 13:35:29 +0000
Message-ID: <70976.patch.52f5e50c593f@nixpkgs.nixlore.dev>
In-Reply-To: <70976@nixpkgs.nixlore.dev>
References: <70976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70976/commits/52f5e50c593f3d5b5af2be8f5c9d7d88ba804728
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../browsers/firefox-bin/release_sources.nix  | 746 +++++++++---------
 1 file changed, 373 insertions(+), 373 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix b/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix
index dd289d203b81..df2224ced352 100644
--- a/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix
+++ b/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix
@@ -1,935 +1,935 @@
 {
-  version = "69.0.2";
+  version = "69.0.3";
   sources = [
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/ach/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/ach/firefox-69.0.3.tar.bz2";
       locale = "ach";
       arch = "linux-x86_64";
-      sha512 = "650e140fded88137d72babd41abeeca478d7b48025b3bf0821467ac0a899932c0a49d59e94a5ec9dcf94b0c2fc40c4e1dee59591e7b9b3a09ccd2693e7588483";
+      sha512 = "ad0e80b4cdb75c10de615451e5e3a4688154eb61c7f5e95144057c102aa0cac4429ccf205e89a80ebdcab01663789984a8cf4911fa1d14454709b6b05330c139";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/af/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/af/firefox-69.0.3.tar.bz2";
       locale = "af";
       arch = "linux-x86_64";
-      sha512 = "d18a0c1b1e9df37c6ba034c5c39fdb4ddade929d949cca06df2b4d7b61e49ad0f9b333c19e8ef661bb80182c77ee69d4462aecb1cd7a91b0d4fa8a067fd2dbab";
+      sha512 = "99eb618d9ec1ef1d402bbecfe99566b010bdd10ddf3f801ab5767cbf334fcae6111ec181099fdf0e50ed005cf9ccc9537f75fe87081cfeb37e99075aa0b0ce3c";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/an/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/an/firefox-69.0.3.tar.bz2";
       locale = "an";
       arch = "linux-x86_64";
-      sha512 = "501fc660c9911b6949f9b43f68ba48f8ec775df22f59f20f34b13831f44954d53b88659974d01a52f184447052a196787f2c4df0219171e36f27e4f444a0877b";
+      sha512 = "91912abbe81cd2b3e32ca5d40d3162256f6dae1c63da75256cb6686e9c529f62d913db5231374b2317efc9f1c2dfaf618da66e2653bf857d0bccb1df77c724ef";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/ar/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/ar/firefox-69.0.3.tar.bz2";
       locale = "ar";
       arch = "linux-x86_64";
-      sha512 = "df127eb1947d76ba1fcd7e75a39439331bd9cb6d1e4eae897a93696a816534df3f9210440f4536127b11a1866aee36fb8a7c4f1d0f5ee1234bffb815058f07cd";
+      sha512 = "4bad80ae487753eb32833e7545a8e0c25f843d6c5a9c328efcfcb3d218d2853415c0e90169ec9b12a7b094060cbbbbcd18a581fd00f230b52d662031b96cf2dc";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/ast/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/ast/firefox-69.0.3.tar.bz2";
       locale = "ast";
       arch = "linux-x86_64";
-      sha512 = "8342887310ba51a523d966e413bda10d93ec8e23e593267ea287d3d5673df30dd9a991bff6358bb91f8c5a5825a0befb45b75b584326af8678fa305f0b5b6a6f";
+      sha512 = "c75d09da7b9c64804f62d7b6630b4423e5c5b03cf6f735bd4a9fc7370e92369e569a9e9c5fe5a313aa3bd14b7f399bbecc3391995fa8a4705f22dcbd4457a81a";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/az/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/az/firefox-69.0.3.tar.bz2";
       locale = "az";
       arch = "linux-x86_64";
-      sha512 = "fc1c395390117c62770a362330068877928b9b3141195effe3ec49517016b501e56f5542c07b6f9245e61f31e046a2453aa8b521c37a08b7a521d8681fe531eb";
+      sha512 = "267497bf8a28e986944abba25d2d2d427059bd283f724ad0b690e017e194df8ac5bab5162c705405e150c4bf87763b0d5b30653b266da028310a6725081ad8bb";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/be/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/be/firefox-69.0.3.tar.bz2";
       locale = "be";
       arch = "linux-x86_64";
-      sha512 = "bd8d861b85abcc9ea35ba6e2fbe02ae226bbe95dd42910e7bb32e62a58222d4b331e2ed432da81138d6babbf0bc701525e53fab9cbc9a68ec41d1c20e64a2a9c";
+      sha512 = "c3a98dbbf58e9a1cec9d0482afe58740b45bdaf0c474cd04a4ffffdda155e1eae4bb01764e1a0b6112085896df8f19fc0aa189655e95a847fd8f333f24ef6259";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/bg/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/bg/firefox-69.0.3.tar.bz2";
       locale = "bg";
       arch = "linux-x86_64";
-      sha512 = "fb26463a13ad0c5ee2bfc0ab8ccb7256bf1a3b8a585755297065b3de44ec65d2ee0ff1cc7cf67f314d10e29c4452ae01d3a7f296c447a7611276e6997aae9f58";
+      sha512 = "53deaad621855f8bad3e93c8fc3239f524816548cc68da546d65c9014666e0f65dcc669c8a149acf316fbd2bec2bb9a349acc5781e4fda4a5c3432d0626f3d4f";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/bn/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/bn/firefox-69.0.3.tar.bz2";
       locale = "bn";
       arch = "linux-x86_64";
-      sha512 = "43aee9e4e2a6f4202a1edd0ac295d2144608fa7fa9607a9399855be6d03225ef6d395ac1089e898515badcb5aad78ec028ae19631efc895fcef2aa2cbac8bb54";
+      sha512 = "f30887c7243f140c4d781e6add0e35863a562c6ae3ccda1561c48b3a2fe8e72df836d1373825d9f1cbae4633c0c83a67ce0ea103be669e480818c50cf8d5e151";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/br/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/br/firefox-69.0.3.tar.bz2";
       locale = "br";
       arch = "linux-x86_64";
-      sha512 = "fd80c5d18a816380ade244f52bf1d6a6811ce1904a895326c8c1f7e9b9441edf3dccb1e01a1867c0bf1c3ca975cefc3e92d177956cca4a0340375ec3063ebb9b";
+      sha512 = "43143bdc475d9cef4cdd9a2e2e3350e2b3279fd586131fe9dc6efcb11657cdefe77b2b928f684f46a8e5046e58b79b28d322de12228221de751cae9e0a784ab3";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/bs/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/bs/firefox-69.0.3.tar.bz2";
       locale = "bs";
       arch = "linux-x86_64";
-      sha512 = "164abe404d823674f85819450277e9e71929cb25a899b2d99621b702ea7a8c5d9bb41bce0f0767348838e1a09a637a2c60fd9d9e7324b05363c08bcaf2ed6b59";
+      sha512 = "54208d86e9a5b5992b97bffb8716104e6eeb4789455f892dfe1c1f60ccf5ead32a3ded631328976b824fce54153841f76f7dced9b2412d7b1ae4a1be099a03e0";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/ca/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/ca/firefox-69.0.3.tar.bz2";
       locale = "ca";
       arch = "linux-x86_64";
-      sha512 = "318f407386b93619b72a1e1e6291adafc62cf9d9200599fd1640b35e0b76f883a81ceb7a93713f5f243debc79e1163d5c48082800cd80025ec80417bb5bf4be3";
+      sha512 = "82c10ec4fb34469a5b3aec42369ecae54a3f42e83360804fa94f953455cf265020e960b7f6c369f047838f2908d3707a66a91aa6a998dcbfeb39397072b9a4a8";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/cak/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/cak/firefox-69.0.3.tar.bz2";
       locale = "cak";
       arch = "linux-x86_64";
-      sha512 = "a11ff622217abb69fa0322e27169947033d77faf56608e1a768953a4848d44e0f02828f849676d2cb46fc37d9b8f0e39ad12a8df93ab5f29c490f2ae9d45e9b6";
+      sha512 = "4d6ee5acf150d680062e5b2a9f0d4bd4fb90d676723c9db35a161ec654a103b25417b8aa53d75db04d5fde261f9d77268a237058afd71d5517e27be84abe810a";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/cs/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/cs/firefox-69.0.3.tar.bz2";
       locale = "cs";
       arch = "linux-x86_64";
-      sha512 = "8e73d9d631482c02a0abe66c8fa029d0ed48427c707b20e8d7fa2f838d5d4095197d89fdf23db21acba96254c047043afb53cb8bfef3de33bac51ab5e4d65b29";
+      sha512 = "b6d002dadd298ea39bffb1f20a6c5108af07c172b74a706bbe06db8bc5b9c3460530d40e21fc5eec63ae156dc551b8964ae5695c8151237731172834fcd64ed3";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/cy/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/cy/firefox-69.0.3.tar.bz2";
       locale = "cy";
       arch = "linux-x86_64";
-      sha512 = "e8c58e39a9b6fd950c9459645a2d3489bc43918b21536ffe8e16774ac26a213ad17e17944d5d0cc11dd3decd701991d3e7b40e8ff05a12e31e5ea1e909bc8af0";
+      sha512 = "673ec361a4a596d810cc0c1ef6e7a339fa628093cd387f3eeeb15ba70065d9e47e52798a666a46f38928f1f5afa4a17d979ed4ebaa5888c16e09ef3a03d6727d";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/da/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/da/firefox-69.0.3.tar.bz2";
       locale = "da";
       arch = "linux-x86_64";
-      sha512 = "8002bd633c8ae1ce839399e6b5e680c12b326b32c87fa027ddd38a2776bfb008803938caa9c9b9a31cb7698b6b098fae2db10dfa003d39d388e95c46431f07bb";
+      sha512 = "980506211d217aa0aee9a2fde2a1f49b196092064a30f55ce3d552b834850801aae2dcefad3382e8b12598ce1d80c0485d1b0b3f230cab03c9c405b7239a6f12";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/de/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/de/firefox-69.0.3.tar.bz2";
       locale = "de";
       arch = "linux-x86_64";
-      sha512 = "7acb482726040a659731baf1a907525be5934a75606e948f4dd256df4ffbfb11fe70137d7a5c25d8a4a6d11e38f2272b2d89a9acb56d2810ff77dae22b8d9ef5";
+      sha512 = "17c9017298d63ca28346ab685e869c410d7cde2e6e9d7d37ed5697196d29fd7e18fba7c785064ea1c03a76042a981cb4ad820976d6309050fc4104e5925adce1";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/dsb/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/dsb/firefox-69.0.3.tar.bz2";
       locale = "dsb";
       arch = "linux-x86_64";
-      sha512 = "b25f88fc38dc03b1ba87ee70636b13c5d2b677beddddcdba6eeb67932a6e5cd5d69bee2d0f3e5336f184d9968f80d76debce102db4b8b2449787c46424674053";
+      sha512 = "8c48bc1fc4156a859ca6dbbf5d7d6f3c1570b3fc998c3c319c67feee200916bc1b8dfa855b1fb8d47ee8db4dc9f243c8532ba9833040e6e6ec8e5b464b9fca67";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/el/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/el/firefox-69.0.3.tar.bz2";
       locale = "el";
       arch = "linux-x86_64";
-      sha512 = "5eef7c7aae58590ce1119b583cd8c32b62143a0776be28f1693ac43ade2ed28cb2bfb529756b553de9e16fccd8662c0735cf91d4766fd9e1216c19deee89c98b";
+      sha512 = "087cdf49b8305a1b03da881f007b1bf7689410efc9fe7d89bd09de0425dfc9e7ea28658e726d7dbd3ebfbcc2e79ecc4333406054a3920bded5d1b034792e7dac";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/en-CA/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/en-CA/firefox-69.0.3.tar.bz2";
       locale = "en-CA";
       arch = "linux-x86_64";
-      sha512 = "0e08e3a4cc7e83f484dd5cc264e5e0797fa610b2ffb0594ff646b444da25d06b450d4b733e4298111b7dcfd9727bef0167fc29587ca5cc65d55eb72c5bb0e45c";
+      sha512 = "8755d66a78faf9abb7b9fcbe5a93389eeb65d11fa416eb2683fcedabc110015f5981e54551eee0b1f384abbcb6d9be6972843bc39b2a780478e58fef5be78015";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/en-GB/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/en-GB/firefox-69.0.3.tar.bz2";
       locale = "en-GB";
       arch = "linux-x86_64";
-      sha512 = "1d6b06d58a49e27a7d6eedac33a3e6ae74778fe8c98368c2e10709d0c9e451cd90d32df6a2165e65e9d78faa32fed514567479aa58bedcec69d5a4fdeeb0ec4e";
+      sha512 = "1295480aae523a37e89d3505edea22e94caf6a85ddba4b024c0028f2a08e3fd2000b7d11d6580d025c46cc393c18496ee8683902810bc7617b2e076ebee55853";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/en-US/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/en-US/firefox-69.0.3.tar.bz2";
       locale = "en-US";
       arch = "linux-x86_64";
-      sha512 = "b7de5546104889f334daaf4751470ffb26ecc845e433d26ad455dab9d443baf1cc0e1c7efd42ebe2df6ce609ef8a08946d83470a78341739195832f51528f427";
+      sha512 = "2da072162f4d35856e6be9d28e6bf14b288c56ffeecc3eddfab9aead3deb977840bdb69a07e6e2e07181c704d5c180cf2a4faa3c0bbe860ec3b587c101749a63";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/eo/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/eo/firefox-69.0.3.tar.bz2";
       locale = "eo";
       arch = "linux-x86_64";
-      sha512 = "b1df1d53c78405597fbf174e270fc49dc1a52529973a7ec690bdd3309824fc295d5bdc980449f0d8eea366548a180852cf38d2f7ceea82d9518a527a9a57bf2d";
+      sha512 = "2edde5ddaecf96eb9afa00927ac311f87b276d96a1f67b8e2360416e027deaab66ba1c08a8375e405b6b9a8b1d81c60643531515d763fa4eca0fed00d18a2867";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/es-AR/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/es-AR/firefox-69.0.3.tar.bz2";
       locale = "es-AR";
       arch = "linux-x86_64";
-      sha512 = "ff89873f85e4cf87e3f6338987e1da54412686017f14f2f2cbd14bd507b3ba0a00e15c45ce2711b07cb3c0a72fcaa778965ed293601eafb991aeef84ed8d29a3";
+      sha512 = "318263b0bbc19fed59fc81c9942a4316633e685575b4479480b395d98fe68b9969ebf66f89ce8680061742d4bf681aca131c429fde6fe4ccb8be5483d96caaaa";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/es-CL/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/es-CL/firefox-69.0.3.tar.bz2";
       locale = "es-CL";
       arch = "linux-x86_64";
-      sha512 = "2ad1c34e64824565b699275d13e74027d5a4950e00bbff71754b221fc9a1f1118414a7d62a280acbd8aa8172175fb54f41e67f6fd3d696a07dd8a888b7e1adfb";
+      sha512 = "a67e1058d1a86518dee7b06967c0c0f70a117b367b84c580132d1b074dc187aafb2985bcfd862aac539b8e7a38c291dd96402ca8b1fda71cc58e3066a30636db";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/es-ES/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/es-ES/firefox-69.0.3.tar.bz2";
       locale = "es-ES";
       arch = "linux-x86_64";
-      sha512 = "ca21787070a5ec6a9009cb04ac214fa86239776b90d6d541adfbff0babb6a16ff51d568cd01a10d19b547a181f123dc4a15bbd5d82fdb38d41332cd192cd81fc";
+      sha512 = "5969f20f74fab2974d7b88cc071802c07dcfbc3f5bb84a902bbe2dcde506e337fa667feb9e33fd9916060f01d162d7d0422874ab3781225752b8a74c4b146c3b";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/es-MX/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/es-MX/firefox-69.0.3.tar.bz2";
       locale = "es-MX";
       arch = "linux-x86_64";
-      sha512 = "63d5cb5c2fd570ef5e00c700aa60294858eed7f953d5a89dabad324ea7c1151fafe990097892da085075f14041f6e7e1b11dd77b4064f64830da9a3ea5edaea7";
+      sha512 = "b63f0b69d5e1a574df31605a913f3a1f06fe5e886e4c92792b6ba47ba79acfbced9a546db7e5a58db55b80d6273811b0c0cc59e00e2f76d59b349c522481a55e";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/et/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/et/firefox-69.0.3.tar.bz2";
       locale = "et";
       arch = "linux-x86_64";
-      sha512 = "f6f94f4ac50ecbe39837e10822fc1824c97094a897fd8426c83f86f2f3ff97851626091c27e71efb73ae4f3ae611da3bf1d419d8cb0971fc2729853cabc2f320";
+      sha512 = "01bb24a114a79c6d61448f8092f35e769a36a7d140d69ab8d391af357f36e6c6ef4fdbdf25e1c35cd3878c6c3f11025e3cdb8ed5f20a943ebf8a32f057d5bc75";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/eu/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/eu/firefox-69.0.3.tar.bz2";
       locale = "eu";
       arch = "linux-x86_64";
-      sha512 = "dcc82582dce399f5620c47d1853db3bfd233be6b8addd3b2e87275f2d88483dc840e50f57674ccf0eecb7d53381065321ce285d046e860a869534c4bb618e7d2";
+      sha512 = "51276667a2541adecfb63e2825b7ba1e8404fb0fb886e2c19d2162ff08ac3f2047217e19dd9707e2076fdc0697dc03d28c0a7304352b81028a8de662bcb85b9a";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/fa/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/fa/firefox-69.0.3.tar.bz2";
       locale = "fa";
       arch = "linux-x86_64";
-      sha512 = "032fa11b3def5f2bfc1776296a4868396986eee1ea4480fdcad33c2a8e4b743803df59aac5088a01300f43c4f2ef2f106d18320ea829d2c3d178c2c42f79bbcc";
+      sha512 = "16ce7ecf7e77b39f5df06af936fdcc96fb5f39cbe637d3adf81f87f841de934d358568460a09811e5d095728eff20d3e88227bb2dc3bc9be02fd7c74251c3d34";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/ff/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/ff/firefox-69.0.3.tar.bz2";
       locale = "ff";
       arch = "linux-x86_64";
-      sha512 = "caa002e10a2ff3f9115b63fb3625914977550401a342e0cd9ca515fd64af3281a22a1a3aa51814370ef18e3ead3d6e093ad6c7b0b728011d8f0a40088168c9c5";
+      sha512 = "f2a0ea60a1f746e23a3cab45c0db32497e84a6c489bd75e9637739f1bab467dbd225fdf0e085688585865d2af041c89df55dcb486a26edee98a71f80b8dd2430";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/fi/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/fi/firefox-69.0.3.tar.bz2";
       locale = "fi";
       arch = "linux-x86_64";
-      sha512 = "12136b4f24c697ab663c5947d6042eb7af0efa676126882009fb8b74bbaddfc25433c0a80f22094e342d3f390ed253b67371e6b54b3fbf7388df2130042079ef";
+      sha512 = "d172e011d6d99fb53b875f7ef2259202b09aea64b2e4022f6308286544b8307402b8fe186efc05d4c2a5e82e2bda91b2ff08b65e564caedf656686bd77065df7";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/fr/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/fr/firefox-69.0.3.tar.bz2";
       locale = "fr";
       arch = "linux-x86_64";
-      sha512 = "f88d755212abdd116d13db212056d6d6eb2c628130c381ed17183e8aa64453b71f514cc22c347f37b9fa40346e2bb95188e4b248dc7429c70ffc306acbf9cc7e";
+      sha512 = "ab061cbb9e1826cc7cee11f432248f63759cba5e23144a83f2dbfef118901216e103c0fbd04bed3e0f6305d4d80afab440222db22c3d1d4a5a1ac6d86e558cef";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/fy-NL/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/fy-NL/firefox-69.0.3.tar.bz2";
       locale = "fy-NL";
       arch = "linux-x86_64";
-      sha512 = "25fc225c9c97850f23bec3317198dcce8b3c802fb672db3cadfe2abe5a77feb2a55a2c2835c35495dfb7dc97039f21ff6d5189fe4fb266efd40c41c45be718e9";
+      sha512 = "45e8c6d14376c4d810bf66a2e07c94575e3b48e038daac3490207047511d165ceaf9c916f814bfac6b9416b1bae843fd1d139e6e2cd76add9037848fb7f6562c";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/ga-IE/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/ga-IE/firefox-69.0.3.tar.bz2";
       locale = "ga-IE";
       arch = "linux-x86_64";
-      sha512 = "83e4ff3f316a537420f92d564397e6d39969cce23497d5ea2da5832804d0ca00781cc430541324ab6d36ab711048637976be9b07725f1a1657997824a47b3704";
+      sha512 = "4c69b706720209edaeff90b8494b2e15814998dbfd73a91cfc98097e9e14a664358143c2a60dbfbcff0d35657957f7543b607aeccbda550052989f1b3a8ca542";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/gd/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/gd/firefox-69.0.3.tar.bz2";
       locale = "gd";
       arch = "linux-x86_64";
-      sha512 = "7b1f1dd35680fa7566fbc56619a467f6d1d32118c74b0b5cf6e96188f5eae9c5c7275353319c755b4685dff999bbeb6cd18c56ae8e24753c6ab74ced6cbbf066";
+      sha512 = "380c4ba4b7437d17433c1edd4fb8d7ac12da349ea469a8cdd8b346324a32a8a0234502e80ccf45a82e1fc639b7680569bbd49cf5d5955108fbbf18089dbbda94";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/gl/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/gl/firefox-69.0.3.tar.bz2";
       locale = "gl";
       arch = "linux-x86_64";
-      sha512 = "7061aeb98e08c3b0ce12d17c6a41eec360a1662dd4a91ece86aea2e1d24ac6e4f99bd678a1a02fc458901d50aa0fb29fd6ab03c0409e771e0664fb02ba4eaf6e";
+      sha512 = "ff7143aafe49bc1bcdd202eb9194ee17147d6ac52fb2758223ff1cba088f5c1a60a6d5b4e508ade1f6498a789d10345add1f8b690e90cfb32deee2f32b904b05";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/gn/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/gn/firefox-69.0.3.tar.bz2";
       locale = "gn";
       arch = "linux-x86_64";
-      sha512 = "56fd0618ace9343c0a5a23a269654e6e4fcf9cd1f0d1fa5170dbf61f6d102246dc3dc68faa04ef601d0b37775733154aaf2f573d4a82fdc3290e3f126962e59c";
+      sha512 = "00e51da805cac825765f6d127bc0b29c37fa82f1aa650361c4bb43a06a0d734f07fe407f45cfee1ca055d239283b6030dd2d99c665f899e79b83adb97245f76a";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/gu-IN/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/gu-IN/firefox-69.0.3.tar.bz2";
       locale = "gu-IN";
       arch = "linux-x86_64";
-      sha512 = "74995df89406da1cb2303c75300d3aefa77b14c7f7af55f6152649034fc87049aebb6f9529bb03a465f85c702fb0cf24f5b08d7d109b4bb7952a331c7ab69cf3";
+      sha512 = "1f7585378b706a87ce5358b8c539c649523d1c35fa292435a6be77819cf386a9b3b3e3c013ac91c96aaabc0bb3dcda8acdfe5d6084100a563a2fb9276e9da0ae";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/he/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/he/firefox-69.0.3.tar.bz2";
       locale = "he";
       arch = "linux-x86_64";
-      sha512 = "fa860c409ab5d77cd4beb48cf1294588afc2343d75cea07c717ad844195364176e14ced2d38f8cb91996899037d213ec04852847628cc4c87b2808d33cb814c3";
+      sha512 = "22977d0c6d7b4bd681fb709770b9415c1eadfb7789f6aab20e6eb9fd00adb92e8747da0a0cf733684107cfb3c55c23e82d6b03aa51f790870290d8e7720ad089";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/hi-IN/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/hi-IN/firefox-69.0.3.tar.bz2";
       locale = "hi-IN";
       arch = "linux-x86_64";
-      sha512 = "c14b6d9dc7e38dcb20a7676b8a8744dae145e8cb99ee5a568aad79e6c086bcc591232e6312c87543120b5ecc698abffa8c7acc83073ede8bccd6cf07f9e16aff";
+      sha512 = "c605c10dd9b5b2487d0f0928df8ec4607983b641df5ee4ca6a05c58654f7ed1763c686f15dfc5a74a2f31ded2f940664ea66ef955a355961e5ff7af13be62db4";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/hr/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/hr/firefox-69.0.3.tar.bz2";
       locale = "hr";
       arch = "linux-x86_64";
-      sha512 = "ae9f7b87fe869441e21d87956ac199440aa3189cb6704a3e55f08e3de5cb714a2c0eabaec9d33b2a0de40c89cc464f731412acb7fc7d11eeccebc24974de521b";
+      sha512 = "36f090aadd839f99ee910519b7a23ad6de596b65c0b254fff2e0a01019f2e3560f6843ed2e1f5d287d3275c5ab37ddd0973c883411a5517737c8eda3c1a05187";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/hsb/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/hsb/firefox-69.0.3.tar.bz2";
       locale = "hsb";
       arch = "linux-x86_64";
-      sha512 = "5acc0a8e09e77e3e98c0f4296e1fb410918db719de853ac3c0e1ddc028a19878bd7b31299cd2292cf54570e8c911318dcd32e74e272e15f7cddd9d74ebb93524";
+      sha512 = "d6e22c3a87e4ffb2401a75f7065965738db31dd0188b9ea001b53d0a07ce45c0f8e930e6f90055ca9c8b65b2b937b242c70b51c89ca924f2b544ee3a80013781";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/hu/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/hu/firefox-69.0.3.tar.bz2";
       locale = "hu";
       arch = "linux-x86_64";
-      sha512 = "82798f3e1105e75bcd0fbce330e01ef0cc6b4eac806d122bd448ef5420e9508355e2fcc477bcd75399c0f93b9be99d0a629356294b132f86376d279c45799b26";
+      sha512 = "0152565aae3dd88b961ef6e93aaa4a5f9528e47f16c6fc8ce9ff2810abe705575b01dfff8149a182f55bb69e0c5bf9df061387f20625411553503e7fa8c73cad";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/hy-AM/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/hy-AM/firefox-69.0.3.tar.bz2";
       locale = "hy-AM";
       arch = "linux-x86_64";
-      sha512 = "b5f4bb43d12cc9337d416b8233f1fa025e24c6e818990018fd90097f762451775dc9d5d43be1dd7ee81cdacfdc071e9344d05ed41f6d6b28869b77273e505309";
+      sha512 = "03b352b62477315dd8762ef6ea1a13e88f68008ae0404fc6b02a9cd14097a7f9e8a22bd8e44df182e949f23dec63e009dc9e3558357b5315d83404aa9eeeeaf7";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/ia/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/ia/firefox-69.0.3.tar.bz2";
       locale = "ia";
       arch = "linux-x86_64";
-      sha512 = "84c2adcbcf52fb3ae64d484b0683840579d6ac5e87cd6361709132c150015f909c9f8036fc6e4609c23a8faa0f53c4f27b15ec32fe04c7d7b839e8c30a720008";
+      sha512 = "8cf4977b9cb568c076c0478fe04753f8d447587224d54d21249f72ffe9bef92e115060525bc5c61145b8710ceaafa34ed67a2b1e28e2dcc77bf0f29063d251da";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/id/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/id/firefox-69.0.3.tar.bz2";
       locale = "id";
       arch = "linux-x86_64";
-      sha512 = "9524f5fdb0d1b5289a30fc2b0c0b37cc1ea45a99e9f8f6292a6d7c53ef65d02278135035cfaf4b8858b67f3795791434f041da81c03e7ae03fa0462403d3be2e";
+      sha512 = "743ec9a52efef4dd80e0208eebaf54f26e2571f67824aa347dd52f7bb67584ca23c1396338eb996b2c68f2766196f60b3c9731009da0ab57997c829b1c3616ef";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/is/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/is/firefox-69.0.3.tar.bz2";
       locale = "is";
       arch = "linux-x86_64";
-      sha512 = "1b5b416a431e067390610893dcc0101a194a552a1ea1251bdf8abca5590128ee313b17a5c2be7c21fee21037f5ae2270c016f4cdc944eb7d9777301d194f65ad";
+      sha512 = "2644fdda91e2be8bdd8aae93c795c2c6b79e62fd8a61642610b40ba3143975f622d10f246d28fc453331a550818bac429c5215ad9568ae75ed90e2c25b105ed4";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/it/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/it/firefox-69.0.3.tar.bz2";
       locale = "it";
       arch = "linux-x86_64";
-      sha512 = "2891360ad4b83a98bd4fe919eb553b5d52b5b07df05a4376e5cfc06e1391f1c007929fbb56e7f541361e156852637c37106a67b943e7045cc4db17fcc55321dc";
+      sha512 = "c1d5bdca7c98a52346fcdae6d9f613a262f3ab6aeda465774bbfbd8064f31d8c51286d373712dd8ead7cd834a28f1ba88dbc5b51ecc7a4259e02b291336e0682";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/ja/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/ja/firefox-69.0.3.tar.bz2";
       locale = "ja";
       arch = "linux-x86_64";
-      sha512 = "c440e77db3c5b9ed0a539bc104eabe38e271f5951d617abaaa3f33ab51573518a2abdbddecd711d087d3844582916e14ba4f1aeb1bfe6e1be59cffbbc660189d";
+      sha512 = "63746f6195e238ad9de18e844a8f82415e3103fadf2ef66b35ffda166dd9ea092395d3377507d886c2f9411ba938c9e609f48b55ec0288a110e87d3957c849c5";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/ka/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/ka/firefox-69.0.3.tar.bz2";
       locale = "ka";
       arch = "linux-x86_64";
-      sha512 = "09bc7fa6d98677149d99c8c0ce38202d6928956907637d3168816197b2470eab0b3285267d98e353b348a39a89ce0330eb3c969493027702a6324ca3cd81f7e6";
+      sha512 = "e798d3c486e29c08aa4db59152241f7ad73bf0a06809f5d1c2c79a539cebe00a3792c04703e9607891ec773a87a1f7e96acf4635578077bf9cac1a247362e11a";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/kab/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/kab/firefox-69.0.3.tar.bz2";
       locale = "kab";
       arch = "linux-x86_64";
-      sha512 = "6ef367e0e7429f93c1ac0664cbe63c1263af2d134018d1aa69a4616bc896e400e798f899791446fa16e7e89aa03d682a21e318ae4de809da8842c44e5778d674";
+      sha512 = "5124c040f3119b326727271ba8df7d2100c369aada176712e7c68bfd8daa75ff0d2d852e3e3d6c54aac37c1b6055a7526bf53c9a749cd90fb937be6614caecda";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/kk/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/kk/firefox-69.0.3.tar.bz2";
       locale = "kk";
       arch = "linux-x86_64";
-      sha512 = "da0dad64eca68f473aee8c09f6ed3fa3ced3f172415aca55ab68366dea5f75ea98f0b384b63be19c6b96a6d29163a91009118e43bd792de6f8c71cdec3d70d2e";
+      sha512 = "58cfc4c27eba83fd80eef1dd6d6e443248f88930cc18174a2af78ff8f6cadcddada8c226035d82760fc056d2317239ae3354cd1024df7ab8e9c4ff5920da0427";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/km/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/km/firefox-69.0.3.tar.bz2";
       locale = "km";
       arch = "linux-x86_64";
-      sha512 = "8409553cd52554702fd3bccd3c50b4604dd39872a2caeca9d6bfa3edb7bb01f1d5f093ddf04fc826152691fc669b9881e295c3d796e0327fd4c210bdca01ebc1";
+      sha512 = "d5545c62f814189e6170134f2b41b063cfd5c15d45a25c06448a6638149a06bbb3ad2cbf89d0774ad2d07b0b43fbdd675923c2a4922af2575bfb7012d4c2f3d9";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/kn/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/kn/firefox-69.0.3.tar.bz2";
       locale = "kn";
       arch = "linux-x86_64";
-      sha512 = "c626d769f319c4cc155fa26f9bd32a2bab60e7260aa0237fbe9e8569a3c162b2e5285de8008a83e94b44f329f59af57df1c5c186fbbd9263a6b4da52120af13e";
+      sha512 = "c1d94490980c911f60011cf95558a98bc7d886470e75370e07540430776187cb419feceee945131d1f2fdddb37f1d4dec8cab7311edbe8955c2dddfd1fd2c537";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/ko/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/ko/firefox-69.0.3.tar.bz2";
       locale = "ko";
       arch = "linux-x86_64";
-      sha512 = "838316274f178e3498afee6bbdc245433f31a92cad50893729263b5399f3fe3f3a97dad77eabfb13648453bc3356d4c4fab3077ee71cfa801b68505f613babc4";
+      sha512 = "db8d51f75aaa94faa71d57b60df630fae619ed0b7ba1a6d01286365e6e6220a85f7f618d81bbb1d18ea0933b902e2a556bfcca042e193fb768cef0db2f962bfd";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/lij/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/lij/firefox-69.0.3.tar.bz2";
       locale = "lij";
       arch = "linux-x86_64";
-      sha512 = "7529cdcade0ed9e1a9adebed956a9f1c5c26b212d4ce76d3a75d00d9dd8edac086e6b9fe2f993d5071230b6f0f5067a9ac9281fc95a4c82fd6cf60f1647679fd";
+      sha512 = "ef082e6cde3e3ece2d95c9b679ea9e78a4c5a017cd6905c7ff9fb8aedb1788448bc209ed2e17cbfc874d87aaef6a0dc4611a9c64360e0f3a3dd0e9fd4c428bff";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/lt/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/lt/firefox-69.0.3.tar.bz2";
       locale = "lt";
       arch = "linux-x86_64";
-      sha512 = "68803d5c8aaf40a78fb6e51237fa36f72142f9ffbaa7c41f845debbedebab990cf6349736ac98ae0ccafd00c56c6f16aaf053e847b31cfa508f4272914d9948f";
+      sha512 = "14557995cb63ff5f933888e72daa9bc0593abdb186971b77e1db3ab453962f06eecfc1522ae74263b13d1ba1370ef80fbfcf53af7b4663a0e481d156f7740529";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/lv/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/lv/firefox-69.0.3.tar.bz2";
       locale = "lv";
       arch = "linux-x86_64";
-      sha512 = "9746365d8720cd416ef13affd40015c25c0b225fc10d9a8d5e28440ca0ffaef5a9ea72572af10f122eeccb9c95f6c0f86420bc82407b968e481ae8bbab5e59dd";
+      sha512 = "96dc6fe4110302c49c67a7bd89f79511f979cc8783ab8b71f3c8468538974961328587db89d7d2d7b5c90b9c40bff53ae0ae0e6ec9d69d3d66201c43309f53dc";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/mk/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/mk/firefox-69.0.3.tar.bz2";
       locale = "mk";
       arch = "linux-x86_64";
-      sha512 = "5fea92de8a3a040e0c2bc9f79c313bc8ec1ed5c6ac3394479cb5e18cd29908c7b5c6aa6e0f3f94590479712e0f1bd70e099d93ce4ea8bb822a65b7dba42ea78a";
+      sha512 = "ebf9fe8f946c69a3d16b8ba7f5af8ca2b393168e588eb796b95a6b36729df6632d77c2d3cfa20f940e395948c63e9115d30e2c8889453378bea0bded40f95e77";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/mr/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/mr/firefox-69.0.3.tar.bz2";
       locale = "mr";
       arch = "linux-x86_64";
-      sha512 = "787ad5c7c176009199e63d8abd55a11b1aac9f815bd9596a80e08298e44f6948ded1c5d03ef23267e129aa7522169569b6a1d23032110c7522f6c68b8012702f";
+      sha512 = "c8b0cf000add36bd0a586ccf2f3caeff20ac90976aa7d0b1132e37384a938b504e5b5a8e516cbde76d884a31df2d4a5e4f22c0ecf59de0262f7c6e4629d680ed";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/ms/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/ms/firefox-69.0.3.tar.bz2";
       locale = "ms";
       arch = "linux-x86_64";
-      sha512 = "682c955257f36be238dc4e6c4770eb65661af1fd6dc46a2b4ecd3d506e08ce602f22366e46bdba91d636eecf943fa0a5151f29536aafba4c488728abf660bd0c";
+      sha512 = "427caebc039ed0aa02cf913f7c9b4dde72b42f63179043f40d5d0fa5c9517383d9efc9486d48b07165301970f19109e47dc390dd312f4373264d7f63644e4120";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/my/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/my/firefox-69.0.3.tar.bz2";
       locale = "my";
       arch = "linux-x86_64";
-      sha512 = "cdfaafd1720039202d569d106f484f6c1fa6181ff2d9128b1de3cbc555c34454391cb87dc9c90557ac62100731243de7f3efcda73d5bf69dbcfcacb76d65f6b1";
+      sha512 = "95cf609edd8bec9e645c3a955372b5b3c495f1063b062ad7b5859973bcd02dec0e911291a5ba2ba52913a7ae81905c1094c731a8b8bdf7a4268e849eec530a45";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/nb-NO/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/nb-NO/firefox-69.0.3.tar.bz2";
       locale = "nb-NO";
       arch = "linux-x86_64";
-      sha512 = "9e147b4dd6ac4bef22c89f7fe7e946bb1546a6a0872e5d9e9fe9b6c7c368e98de365cf6d55bdfd4d4f826abc18a8992775e07552c9f14d1156c2524d3fb4d8e6";
+      sha512 = "cc38f0c1783fa69afa183878de4ef8a95839034c30b7ca10b345945852b75fe630e4165f1409231084edc98be86b5ac1aed4b8c59bbdb7b8a442c8113e6110a3";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/ne-NP/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/ne-NP/firefox-69.0.3.tar.bz2";
       locale = "ne-NP";
       arch = "linux-x86_64";
-      sha512 = "528e2dbca84dc8ca16393c4b037e0ae3eb95896342e5bcdc4eb068f5e42509ccdfeda1995b483fc76ebf43d09d7362a6493936588d4cc649a3547868d1377314";
+      sha512 = "751f6f23ab3ac848072e72138f47835a343d304712ac8fe47b77f940a6b36c37fac28949ed0c7df26f2f18b198bef57e984961587d29caf92c1ed33f9df35228";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/nl/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/nl/firefox-69.0.3.tar.bz2";
       locale = "nl";
       arch = "linux-x86_64";
-      sha512 = "87cc2663920121c158c626be7a89a5a96d933f23c6e6c29958ee077acc0722c99f6e8728aee40e1a5249fd7af8259c2904768d26f7d0ed68574b4655e03334f2";
+      sha512 = "558d2a0cf18d63c170890308d6584fe8a62131603661c34a378a4a2791f41422e369eda25e0b1614ba5fc63279271115a270315c17fba2bd1fc357c72cdb6483";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/nn-NO/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/nn-NO/firefox-69.0.3.tar.bz2";
       locale = "nn-NO";
       arch = "linux-x86_64";
-      sha512 = "bee76395e5941618ee0ef3ce4e602aad58916456bbcc2d348240888810d86d0cc0ec7f24309c610988acca106848227b6c8427a59e231d6103a7e8e73a4b74b2";
+      sha512 = "3da75e1436f80afa59adc4df9e702b8b7bc25fc85e3a1d1caa8173c90a6bdb3f8a7fec80f1363bcb47042880bf6622e7a6e6e20cff9ad7129074cc70722fc495";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/oc/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/oc/firefox-69.0.3.tar.bz2";
       locale = "oc";
       arch = "linux-x86_64";
-      sha512 = "70ec55d6ce83982a3fc6e84a4850a580eb461abb92ad74d8674f5fea9e87ffeb3ea679bc2786d0a8951292c9a9d1bde008edb696121c26d9ecd618583b78312c";
+      sha512 = "6a1b838b418b6c1b948e8a0b38703da5782521530b8fc293a40af8a5c3e8aa051d3e38d8525535d3768d8221e73ed788015208362a5f91592851f60b5704dcb7";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/pa-IN/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/pa-IN/firefox-69.0.3.tar.bz2";
       locale = "pa-IN";
       arch = "linux-x86_64";
-      sha512 = "38d808b9b4cdfb710667514d8d88dba29ab19ee4e33780791b1d6e8e3e01db532bb2e8297d4bca658e20cf65de18279d77e1af2f0aa0a2b66552ef2e712010c6";
+      sha512 = "509f7239b66e893fd9282b22af2c5548882e73d09fbea5c3cf851d62f9e6f0c4ad6c839552a139698110b7e0ddbbe5267b57bda2328910fd1d667f32b569865e";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/pl/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/pl/firefox-69.0.3.tar.bz2";
       locale = "pl";
       arch = "linux-x86_64";
-      sha512 = "87a482bcd54044a2b42d2716102814a07f03254407abe7fe1d242717040c5981260f7df2bfa46ee2dfc709d517ff5e1d4ab8d203c0640503eb65edb39cc93601";
+      sha512 = "59ba383ca2ee3a686c04f38765759df9197b2b47eddc01cb14105d7a2936aefb41c82078294bf2ab8608a3fcaf00dcdf01f1dc65cfe1731f26ea05b8a2ca45cf";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/pt-BR/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/pt-BR/firefox-69.0.3.tar.bz2";
       locale = "pt-BR";
       arch = "linux-x86_64";
-      sha512 = "ac9b20c4719e2d9f4f77d52c850a32d25b0beb53d2e320f7eee4044f72543a5a4f0051060d9b0c30b50e8643e20bcb57e46e670a5b8b993a1b330c345e71acea";
+      sha512 = "ab4ba57ab0689a01dd35d34c741c871cd4b64069be34496dc7ea61c806c102ac94e07cee9adc37a1cbadc7379bee077e757adda408768b5fed0e45f16af6d0d5";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/pt-PT/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/pt-PT/firefox-69.0.3.tar.bz2";
       locale = "pt-PT";
       arch = "linux-x86_64";
-      sha512 = "27a2871a7687d3d9037f5f983670d1f2e34d31221925e26f6aa8d39fd0efab85495f54dd7c154fd4974968ecb1798eed3177315575a949d9e0b9900dd2f34c39";
+      sha512 = "6f341661a89152a70eeb4068b1fd6c9a8cfd15db0e34dcd6bfe4808565522e675c9002267fafbbc31fe266f39b4c7cccbd3cae609946d48c80e324af6da69250";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/rm/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/rm/firefox-69.0.3.tar.bz2";
       locale = "rm";
       arch = "linux-x86_64";
-      sha512 = "f7e45e4f7b52a016eb97778340134b9d8f8358c7a37fafb8a29225323767147991030a1be996bf9f09ff777716d3a179e18e79ce784ecd3aa0df4167df5b1c1f";
+      sha512 = "01f572c47142ee8bfdc7e553ea6f674225202351a9dc131d6468e3c8878c7d5a3c339017e0da1759aa9e2d1d2741ac385ae3606c31f71790ef1e4facd93c80d7";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/ro/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/ro/firefox-69.0.3.tar.bz2";
       locale = "ro";
       arch = "linux-x86_64";
-      sha512 = "792d13d134c81a072139706d27554563fbc84f3063d71945055d13e9277f6b6dec13d4af0a2d3c3ffd5a36ec64dc1b6f2b5ff3634c19b7f4fe290cd16f997a25";
+      sha512 = "c80d0a9f1381a71a8d5415df48936890565b268ee37f0c018fc75558e33d18857525e94b466b7e71371ee71120075dd156205e67fcf72d05a2a3b4291023706f";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/ru/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/ru/firefox-69.0.3.tar.bz2";
       locale = "ru";
       arch = "linux-x86_64";
-      sha512 = "ebbb9f69e090f61ddebf3013dfade85ee9d2b448394bbbcbd638feebea27f3e1dec4314644210ea9e07169cf81f06276c7fac42dd0adfc90087f0dcdf4b3f603";
+      sha512 = "987cc945eeb93a34d8c6afa4334368f98ed11cc8000a429810ba5343311abb0cdf82a80be522d3dd8856e78632ecc5affbf6913d3f7d91d25503212231a34b37";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/si/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/si/firefox-69.0.3.tar.bz2";
       locale = "si";
       arch = "linux-x86_64";
-      sha512 = "160b341ad9cbf78e4a518262b392672bddca2c54bc4695587afff79448f192d032cd1234d58c2d2be0d437a7934c7eaf29929e60ad57a431574ceb3e48e26e13";
+      sha512 = "022d5526930165e76eb7374cd2efd622be7ddb15caa0170568cc9051c164441c1aaf261c9b946fbdb6a26348dc7afc6f0745fed3c6cfff88bd1221c9b2685508";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/sk/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/sk/firefox-69.0.3.tar.bz2";
       locale = "sk";
       arch = "linux-x86_64";
-      sha512 = "070a8c830a2424b96ab8a8ae0f590dc982b775fb237abab6bfb023d35cf8fcbe21bf608f5c684cafbc7c48f7849811c2c0deacfc73633cc85ca274c8348e96bb";
+      sha512 = "72ca98d70d2b6df5f8814b8cc0acd06f13e5ab9287fd517db4e62808f00bab2a3602b29142da7af1a4bb153a445c7c666b83f980ed369bd1391eff995091787a";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/sl/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/sl/firefox-69.0.3.tar.bz2";
       locale = "sl";
       arch = "linux-x86_64";
-      sha512 = "e29d6a7bad88f96656242539f316ec20116779f1160ec5795b8922e86c9b12bf6a687cee3db322cc5a574e5371919864c17fa39741f930f2cd32d3645e26a010";
+      sha512 = "2279d3810f162b66969400ecbe9dd71f19dd6563a04dee0ff54a8b3545e674f9cf20115e14cc03accfbebd89091a7a027fa347651daa40731e8b66ccbfd138c3";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/son/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/son/firefox-69.0.3.tar.bz2";
       locale = "son";
       arch = "linux-x86_64";
-      sha512 = "48286ed90c08ff2fafd22964fb52791bccfd03a80f03d2bcc22141b4b8bc06fd05818923048389f80dd93046dbf28a1d86ea0612f0bdfaeacbcb45f0eb643e52";
+      sha512 = "b2564640402a40c57ecb8bcd738046e66b02efbb2c9fed65be25661c5d8f2827402fd00173bb99f441b66a83753d38372beeeec3175db81dba84f5b8c462d91a";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/sq/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/sq/firefox-69.0.3.tar.bz2";
       locale = "sq";
       arch = "linux-x86_64";
-      sha512 = "179c51438cadcf6f669c75d1db3ec4e79cf8a943cd2242d80727984c90a2bd7c167832e465e4d0510fb385bde450129ec48f4f97d4aec6d4f78d753a2d2cba7b";
+      sha512 = "25a7cdb0ea6dc855e03603afcb3abb7de590c1bab1a83f27899cc0f768f338f1a0ed801d74cab3d61e7aef2ebd9f528988729b6cd25a6a32723a8589bdde1b63";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/sr/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/sr/firefox-69.0.3.tar.bz2";
       locale = "sr";
       arch = "linux-x86_64";
-      sha512 = "96c8cbf9589a2b00e1318f5031b26eda5b44fd3be002f4d47f2df174452273baa36cb427b31168206427b23e2002ba4fac666803c498bf45b95270d70b25ed21";
+      sha512 = "bde2ec76d9e3e2bbd5d9db202c1e4c24c20a127c1e762881ba964f4812153a6d17552c0c734b0446cf495a36bfcc5cb403376b3e57af1eb821fc85b521391c7f";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/sv-SE/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/sv-SE/firefox-69.0.3.tar.bz2";
       locale = "sv-SE";
       arch = "linux-x86_64";
-      sha512 = "a8da64283b5c58693c91270a7aef01ae8b8332cfcef6e2c3c989ce72effa7de00b3e162f925dcec23cc1d9f7e29672875d27cd81656b55decc67d59ba2a5ccb8";
+      sha512 = "ff2faaa935111b3fa657ca187af3aebac8c8e5f69ed7cf40aaa595a025e2736eedbb2905581e55fa504fdf32820800797023272b59196c028155506c2f8d46cd";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/ta/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/ta/firefox-69.0.3.tar.bz2";
       locale = "ta";
       arch = "linux-x86_64";
-      sha512 = "6f505ce970579f59fe0d6bee0a38754cb1f2762b550be21760199600c34979f6aa943c2aaeaad74299245ca8b4c8834a7d4349e328121b1db375e188f1675a8b";
+      sha512 = "12bd932530262510ae234d4b07558d1d9e637c40c4958b579ddb8bb59a33a1069e3c9bd969cc8b84ce97adcb948f57fdd1e24c24a8093b7e5714011784c39252";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/te/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/te/firefox-69.0.3.tar.bz2";
       locale = "te";
       arch = "linux-x86_64";
-      sha512 = "a171b0bcdc1ff9a21a6dbfa4db5fa83576d16d51445384bcd83a9ffae908f9a55077cde70f22a34848b9ef2841b162e86ba9aa2ec4a8bd38fed9ca9e021226e5";
+      sha512 = "9901e03344f7c9a15018830c8a95e863d528c59d739fd87a57f992dbf4451566ba7aaea0417fb94419a9530046ea60a15ea147741c42c8d8814b259f3805b792";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/th/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/th/firefox-69.0.3.tar.bz2";
       locale = "th";
       arch = "linux-x86_64";
-      sha512 = "63af749d36b86e113a768569f53791a3c8ac156434f4ed2651f1cebfe9ac565e142ec406af44245e76e661fe30c9fd070f7d8078b98c720699efaf63ccd88d20";
+      sha512 = "cfe19582227a4078ef6f6f2eb2852b7c2a21d84c8151e04cead54710c1c9d4c41a93c1a523c8a7e3ea1400f52dbf9d4521ff95f1080dffcbd6feac696e6e0943";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/tr/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/tr/firefox-69.0.3.tar.bz2";
       locale = "tr";
       arch = "linux-x86_64";
-      sha512 = "3d519e4fe21e5637a3ac0c9a4f67dc3a473fadcad2078f933d2126cf524893b638cf8a4b69522f3209d2ec2560821b469d89c873ab3b83da8f4515898003af90";
+      sha512 = "99778a5df6dc0ccc0dad533bfa0301e06f7903c5354cb2f61222b88e98b096b6d0564e3f8a76f03d46bf240147da7d55b83c3a820b6912dc5a1a8e899efbbd84";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/uk/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/uk/firefox-69.0.3.tar.bz2";
       locale = "uk";
       arch = "linux-x86_64";
-      sha512 = "0b155c61963a65a13b88d630f81407b5b9aa38ec2a66dd95e8fb125d740b9a802492dc799d3064ddb99d84e7d36d279c0295a77ffe06d28deafb211cea12aceb";
+      sha512 = "24dd0a41d11799632aff6bc2c54f1832102408b13a01a3b50bda8c824b1125c1c8b9855b442f0a500695749bdbc78ee92bc0a270e2ff900ad960c41402b500f8";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/ur/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/ur/firefox-69.0.3.tar.bz2";
       locale = "ur";
       arch = "linux-x86_64";
-      sha512 = "fcf8432ea95d66466ba8ab254f630924ccb05432d0b3a7424813149e02dc6a8db6b29c5c11be65820267189594e7e5bc4a9f7f3b9ffc80c1334bd24faab3fd07";
+      sha512 = "b287c6a19e972d46fea27e47d2e68efee6d5f7cb2f2661581a4175ca7e18fb39fe4971a12d40461ec78bae1835e3557f092c18ef1aa9e9e1011e54df970a394c";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/uz/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/uz/firefox-69.0.3.tar.bz2";
       locale = "uz";
       arch = "linux-x86_64";
-      sha512 = "89e69e07500096124d9d5b75d82d76fa245dcb86973f588fd2db744e162b8a89971005e4ac3385a1badbf5e195fa04ee4216d0737ee0c5d51cd1995e9c03a107";
+      sha512 = "bcdfed746165489d6b753f31d6bc89e427fcd89ec8c78bad2b58eb82f7f463769d378f3878c2a175221f51d2c4bbbc98f9736da381f6fb256a421c5887d3ec88";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/vi/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/vi/firefox-69.0.3.tar.bz2";
       locale = "vi";
       arch = "linux-x86_64";
-      sha512 = "5e8d1b3a719368a7466cf84f486ea5f8c26b6907bf69376291db8fedc18f8e7e2c7bd949c8b156fc4eb3b8fdba630395373d48032fca8c0e5f4b2a6d411503c8";
+      sha512 = "71c2f5199204ee1df064c0c4d1148828ff1ed666e3c211d6494adf4fa20f98685d5fd5f96f4e7b3eb1a3aedee7422b72c28431628175dedb23e09c1e952c0c80";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/xh/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/xh/firefox-69.0.3.tar.bz2";
       locale = "xh";
       arch = "linux-x86_64";
-      sha512 = "dea545c6f6e9304ef94f9dd33c1ef39c862db7a4d9f0cefa81301dfeca1f898382229aa7ff960eef51b3f216ba69a70edd17a64ab6c936ee7cb1c0b5dc02bb95";
+      sha512 = "dc599b3e7031eb7982af3fe0a0cc2b1538445731033371cc562a176261dcd24f9093a10d0167acdb52c4055007aa61a78612e1fdf5588725e6442b44bbf8c898";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/zh-CN/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/zh-CN/firefox-69.0.3.tar.bz2";
       locale = "zh-CN";
       arch = "linux-x86_64";
-      sha512 = "1f09b9bdc8b7dc8e05132d8b448cd95f3241a539a4a76756ca3eacfb401e40251463a120596d33a84f447508e4872a71de50b509ed01b2b6f0d80d4d852ce8ef";
+      sha512 = "2be45eb842a86377a13749833a0bf76bda20773b7763abc79aeb41fcd56f526edcf3732cb2508491d3296a6c9d6c7d19d33779be0bdedd61380597cffcbc2ba6";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-x86_64/zh-TW/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-x86_64/zh-TW/firefox-69.0.3.tar.bz2";
       locale = "zh-TW";
       arch = "linux-x86_64";
-      sha512 = "9a219a35dc0cbad6bb98f27d55b654e1b3277e30ddfc3ca40a436eefd3ab49854ad92844a9abb54993214a456858fcef317a3400135aabc1cc879734df70c858";
+      sha512 = "c8a9c0d4c8449adafb65bddd51b571dfe19e28a5e49b18abd68da6c9310efc0b1fa057cea58d00156ad554d46e8db87b2bb0f68f45b4799850b326d657dd4f0e";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/ach/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/ach/firefox-69.0.3.tar.bz2";
       locale = "ach";
       arch = "linux-i686";
-      sha512 = "b8ce88a7adf8b4a5fb39fa810c12500625f077f31938c0215642e263611ef99982912719ef0e9989704e4d79100a2234123179a0e352886d7f6052184968cae7";
+      sha512 = "12e62cf933d9a0dcadc78e76261d30436070400f676086dbce7a5a640d9e7c824877e0ffaeba673bb13c7ed3054460ad9a478ed67262e9b0277011db5597a596";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/af/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/af/firefox-69.0.3.tar.bz2";
       locale = "af";
       arch = "linux-i686";
-      sha512 = "bbd7ae4ffc80f7b15166cf80589b406c0e50851bb1e3935450cd376d763fe4a54be138be16ba3d6de3d3d416559e626ef7ca6400500b3c80cdd5bab10a1acefc";
+      sha512 = "90258f1ea843e7c6c42a210608d1ec29e0aab5d44a6fd9eef359f3bc51f2150165fb979c7117b5e6f65c37f47f79b134e055cdaad33a56c20694df34e0c583fc";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/an/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/an/firefox-69.0.3.tar.bz2";
       locale = "an";
       arch = "linux-i686";
-      sha512 = "2086c62510b52f87e980557dbf14a859ab5a622b02e5ae04ecc7d483cd22ad1126a4ea4ec4736fee792fcd741630fcc5ed8f6e66759502ec583805cae0cf9011";
+      sha512 = "14ad4db9a776499b85d9d42fc6da4cf0786aa6b0781d9292817551b73f39f316284ac2d755a4ce03f55121092b8f4995592d41df2bc62d228ad27593f1d7bb45";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/ar/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/ar/firefox-69.0.3.tar.bz2";
       locale = "ar";
       arch = "linux-i686";
-      sha512 = "391a85284f0542fd35363fea0ca566a3f06db3ca06c47017d7f3696cfd41ef56d97dd51667f80e04e079e187f1b214871d552ab6139108927353d5f5bfe6ba81";
+      sha512 = "38ea74d1a2b81ba3f89ee465ac0de63a7133aa8d5e5fea5640a592b88c773b10e87c1f5b526b8c4e275485e4d6509ef8e34d8a4f5177eb52467b2552d6b41518";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/ast/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/ast/firefox-69.0.3.tar.bz2";
       locale = "ast";
       arch = "linux-i686";
-      sha512 = "1336b446a8473fe82eb2a9fe2c00e683ff80d24629fb80c37378ffac713b4cd7a617670eeca084018da3b9fa952e9304f6f32a6d29a28213fa49f1aa9d52fc2a";
+      sha512 = "d94ce11689ccd43b4df566ac954ba8c557b47ca485675f6eaa07e39731dd33a50f16f6174b56ed168cc65969775c55c0c3131ed2cd807e89ee81a07753161884";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/az/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/az/firefox-69.0.3.tar.bz2";
       locale = "az";
       arch = "linux-i686";
-      sha512 = "f55cc621d04c9d3899e35652a16dd70f299c7568694b3de2135c129369ccb6471c0c7b811182a9b5eb6c803ab9b2c169b99911aa2de30c437fd8eecaac8c1dea";
+      sha512 = "46a47a49fb51f2703a2f8cd1b4c6b951765d5a462356ae871793556598b540a98432f4685635136c059894e57d9e091a346bb01c03b3021e8c0125f704cba2ea";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/be/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/be/firefox-69.0.3.tar.bz2";
       locale = "be";
       arch = "linux-i686";
-      sha512 = "6638a25ec12cac9d753bb524d9b5531c31e11ce57fa607fd0a45ee602a34b32b7b46cb62db18d14fe21c15e4273f9109f04e08dafbbb13fe56e8b4dbb2511ede";
+      sha512 = "1292069834b5d1a26df2cb8ae69379304c20a71a1f3d1893fd4ad47b7cb161302a471e1c0fcbce49bed26875db57f4774b5a95cf639c4e67b7bf1bd2a09e96a0";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/bg/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/bg/firefox-69.0.3.tar.bz2";
       locale = "bg";
       arch = "linux-i686";
-      sha512 = "fa01acc679b88354fe6db0e1c757dfba339ef7bf4f95205d771edf21c62373770000db2f794e34d86a0e8a7ba31aa7d6d125a70a305fbbc434b84e8732e361be";
+      sha512 = "31fc0662750de2d01e110c0edb51929cfc94d45113d0aca6c2f3643823bb31dda72536fdb1c5572f1ae602d42cd89a1ccc1df731308bfd53b91d154b3b0088b6";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/bn/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/bn/firefox-69.0.3.tar.bz2";
       locale = "bn";
       arch = "linux-i686";
-      sha512 = "5ffff990d4ebcf3933577350777ab7bc7798d6e8ca01a4cee42f20c90473c48d2c91884868c22c44153894ced374a0ddee7e8aaec5c3d6ec3f419c20468e0637";
+      sha512 = "1819d5314fbdac2c6896118c82cc885c9ce90e530e81a70c9cefd1d55407f7ef5468b59ab98cf53e4a5930ebfbc375135ad83dc9222d9380e5e1ad33e5eb0b8d";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/br/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/br/firefox-69.0.3.tar.bz2";
       locale = "br";
       arch = "linux-i686";
-      sha512 = "2af02050e3ef328bd4669f99de250eae122ea13997428b94b13ebc2ff66bbc9d49d8ae9660a30c399099ab700bcd2db2ff2ebfff7e40e379ad119315dc8bdacf";
+      sha512 = "7ae2f3874fcfae34d6d1afb737e8418d785d775c26f2214af3bbb7be228b6324da0a01420805698c4f7fb52e8d3ebf0643f80fdf0b0f8ed901416d5bf4a1d252";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/bs/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/bs/firefox-69.0.3.tar.bz2";
       locale = "bs";
       arch = "linux-i686";
-      sha512 = "c311a75c53820fd05fc41b02e41a70ba6f3802d1d48e1e66cc76e24e7f74416034cdcdbcd189bac0d8b88088fa5530deb22ba6bd04e238a0ba8de13af760fcee";
+      sha512 = "b917e4d885d9646f6494d4d4df1c59684efd05730f7e769327937696d85f31f9c56c1ee583a466da8c6047330311103fe82b76e90bbdb08d257c4e3ae18a1f97";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/ca/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/ca/firefox-69.0.3.tar.bz2";
       locale = "ca";
       arch = "linux-i686";
-      sha512 = "3fb3cffe26403fda0c578ac815cde6a1d79227ad1cb4b27706d805af0baea726f292a79bab124204e50e90e07fc61a921554a72a19c6960fed846139ff7efec0";
+      sha512 = "66d807115769e2e66ce67a49cbb2d3f493a935a3aad442b40c8ebaa954700acf9c574a1de86e39b66303db24b32159c720f138ad8b627d8b9751d87b751d4888";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/cak/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/cak/firefox-69.0.3.tar.bz2";
       locale = "cak";
       arch = "linux-i686";
-      sha512 = "0f862f6dc7af2dd8f880edb22c678a20fb0e3a84e3d904c882970ebe7c6d9f66e33cc6d2a0644f8e4416a45bbc44f712bfb51b2009d75635317870d558fdeef1";
+      sha512 = "19d7d54ad32c5e3e357e2f02352ce15284dfb75bd3207ecf95d3bbc0cf10a1abd57d86429cecdc6ffb9b74b5ee6b5f39146f25f1056f461fe5f3c22507f5d185";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/cs/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/cs/firefox-69.0.3.tar.bz2";
       locale = "cs";
       arch = "linux-i686";
-      sha512 = "5716fe5ac9ace990cca650ecc7c169cc737fb75031d8eccbc181f79acea019328a96d0e8132325a0161a092e051ed0d26fad60c1426ae8245799ecc916ac440b";
+      sha512 = "f414f1f4dc59c1099f5f830a8bd9b52777516ccf222f0f8d18e32734e4548272681d626ca4156034bf078ac30221e9f523a3cd432b7981b557428ccdf91ffc25";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/cy/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/cy/firefox-69.0.3.tar.bz2";
       locale = "cy";
       arch = "linux-i686";
-      sha512 = "c903d8206a0175c5c34a1b4fbcacd5b8139adb721cae921c586851ada8d29880ae1e601286a8a4bdbba8f3f25e9943b63cf449785dc8489ac2d437ac3412bad8";
+      sha512 = "245e1ccdd5b7b1f1b59630085bee6a720411d50619468c0129079fe34a87ae1f535d1ba442c733f1c827f3945f322a5f436d1b6cb205f2a2a044cf4e42acbea8";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/da/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/da/firefox-69.0.3.tar.bz2";
       locale = "da";
       arch = "linux-i686";
-      sha512 = "b2618aaffb14618e7f649c9dea62ce945d5db8a13d8ca71b6377d03df30ac57b18c7d009931704c4be6120015ad39128a2f1f6953828e5b3df5eb4c92aba900e";
+      sha512 = "6351650b9b15d835fafdc152ccd70b95444370f62610006cb5d61b50d660746d693cf0c4bc25f86a99d0acc55fda8c093c0254c942d0bb3720bb5afcec1ebe1e";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/de/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/de/firefox-69.0.3.tar.bz2";
       locale = "de";
       arch = "linux-i686";
-      sha512 = "03bcace61e808f009d4bca532f88ae1fc145421cdc4f35613e4224c0a96ae4b251db1e95041da3a7cb4ec96c438a379fe3fbb0b84b672c881f733c300b7d925a";
+      sha512 = "8bed0a7db7286c0270197ea04bcc65685cecad9c88b17d079f036c1c09ef8c9883d23289406017e44995ed63e24088cb7e55e89207e47f54413bdea314fcbd8b";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/dsb/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/dsb/firefox-69.0.3.tar.bz2";
       locale = "dsb";
       arch = "linux-i686";
-      sha512 = "a8e9a7e62a84f9dadfb3028781659d3c7df23b8d922ae8424bed8a0f3cd61515c5c41f70c1d89f243fe949953e7885713ecbf89193ad78bf08c23402e27db478";
+      sha512 = "731e79d675ab873629e4f99f272b685b00a123d2c11485920961cca3c627172633aca545167a9d4abdd846308cbab8941d5274dd889bac8151feedc9e256e7f0";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/el/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/el/firefox-69.0.3.tar.bz2";
       locale = "el";
       arch = "linux-i686";
-      sha512 = "a34958a80d35c01dced2a53451d300d87b1eba32154ce15eb1588ab7c2ddf4d9b521c60b6746d1372c63375826a84adb3dcc61edfabe264ead2ecc05281f2e4d";
+      sha512 = "c956ecc1503cde7ad937eb877efc5ab04216c717c28087e03ec791c0f8094305a0ab9f9c25552ccdb0854ac92cfbd6adcbec190c2bc8f328283f62e6dddfd853";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/en-CA/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/en-CA/firefox-69.0.3.tar.bz2";
       locale = "en-CA";
       arch = "linux-i686";
-      sha512 = "151471c8ac80ced526160a53c9026aa4c374c48e7a4f548da386f744a2769c26b36b67566487933c02d8eedfe839cff62c7496b3d91af516df20e0b35c9da8c5";
+      sha512 = "479d18ca3219d5a96d0ee1022eb6635c4afff53bbe6da0bd74aaae39217e4ccdce16c20722b86400d13ea5438d82abf1ea8d9f7a4a35e9d52627835ea8eb99c3";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/en-GB/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/en-GB/firefox-69.0.3.tar.bz2";
       locale = "en-GB";
       arch = "linux-i686";
-      sha512 = "4f618d64d981d633dc305e4fea60439d382ea0245212cbd1945737bde2d1afc65c69cf1ae33a609d775879471aa3a125bcfb1b0c646c5a9cf905ef0aeeacbcc9";
+      sha512 = "a0b00a41ba3254558a419af13d2dd413bebecea8da2bb2e67628a74ab3f31a9f7e7e918e54cf1dc5353164dafe8f468272c916d67cf05af8b2773a0975f5fcb3";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/en-US/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/en-US/firefox-69.0.3.tar.bz2";
       locale = "en-US";
       arch = "linux-i686";
-      sha512 = "a90d847edef53119ba8014501c6fadc940085054a6fdea3d565e31c5f054b1c1d1d04dcdb9cbca8a2a123dd0080a36e7e733cf4178a782fbebe7069677b28f23";
+      sha512 = "cb67a16ed720e3de0c97c40dad011c3a3b5e860b7df65434b2bf7d15bc04b4d57b7020d2da2727868e39ac81f0c31c3e69abbc80dfe1ed7c46405e70f53cd970";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/eo/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/eo/firefox-69.0.3.tar.bz2";
       locale = "eo";
       arch = "linux-i686";
-      sha512 = "6d88b395dba7cb3659c701e34e3e8dcb676f906b76e5985fe6b00e7f35a760849d1f265d81046854b7624f5d73566ccc4d402b31b302aa712c48e374ec0c4275";
+      sha512 = "31bc8c58a436bf88813cd493b84df373e651683b8478c64d0f6eb653152efdd5e39b1b4eb1bf370d8e4d462b68ad281c615676ccf638d5d0277492765fb5ce9e";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/es-AR/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/es-AR/firefox-69.0.3.tar.bz2";
       locale = "es-AR";
       arch = "linux-i686";
-      sha512 = "dff444623c2e36adc9bad96397a852a1b3b48b693ddc36fd0293025bf9ba74084e2a31c24bffe08d402cc4b55b95a7845dc26db16cbfd0720e51b24e17ea8b1e";
+      sha512 = "b6035653329043d21bb603c9e74a338e56e9a6d80d47478104acd8898eb92bb1737bd3d0681d17b8fefbbf49501241526c54880fa39e8e1474a70099fb3e09a0";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/es-CL/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/es-CL/firefox-69.0.3.tar.bz2";
       locale = "es-CL";
       arch = "linux-i686";
-      sha512 = "483e69faed459cd03ba2b23cec038634381ee7f6759d8947cf741da667891c9f9bf2e0276d4fc754cb31281b391ad22170ebc8e710eec8aef65f922e4293b8d3";
+      sha512 = "51ee816e253467470aa313cea2c56174302f57d3a7b78b061063542bdf60f50389d5ba35ab9d24a94b73b616413c74324e09a4dbe3cc0527009159195cc8f66e";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/es-ES/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/es-ES/firefox-69.0.3.tar.bz2";
       locale = "es-ES";
       arch = "linux-i686";
-      sha512 = "a0fec9000b79fc5852599de23469b623d1d813ae3c7731924e579967b1297261aec6ab73d605e4171725641f2cec17d8498503d16e93a371767da7015042d69b";
+      sha512 = "0e3c5c1969d4f4a2c064256ada3c342be8c752f98aa17182a62cf635d28cdfcd0ffcd12417292f59f94a7bc2e3d000ce6d472ca973b98470f43b20d3477ac9ae";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/es-MX/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/es-MX/firefox-69.0.3.tar.bz2";
       locale = "es-MX";
       arch = "linux-i686";
-      sha512 = "c87b41584fe94cb995defe294402ec879fc44334f669bae1d5688bf661d6fd43f1715f221634bba930513fb612cb8602f5bade200cdc27f55611e56b709ed049";
+      sha512 = "22f3130b02bbd4b091144a773a7dec4708eb0d0670d502b90ec01139f063755bb4ffe54eb1b2929c3a4a4406e2ce2688996e2ebc600e4c75bae34d974f4d8276";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/et/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/et/firefox-69.0.3.tar.bz2";
       locale = "et";
       arch = "linux-i686";
-      sha512 = "d28baeb886d075fdb60785476cda5e133fb4afb3108e4d2aee0fa87410ecb556faf7678cf2557dc8e6bce1fd1e0610af9215ed16b5bc92a57a9c789ed5518c5e";
+      sha512 = "893129ff7d3b2f32cbd1682e9671b17b6e137f9229df3ef41695a5e191bc073aa4bbbe1018a35e0b48eda7dcbfee4d828f212d556ed6a3dcebcfb7d203aeaa8c";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/eu/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/eu/firefox-69.0.3.tar.bz2";
       locale = "eu";
       arch = "linux-i686";
-      sha512 = "c36b95059cea376a02b4a64161e712ed262d8754994168181278b8d87d806abbcc217384c5610aad6ad42a0372cd828d3cc081841c3ff89f805eec37d1d478e3";
+      sha512 = "a3f1b4caf3be1fdbbff0515892df3b3f8948129269176ce680a17d870a224623c8c4578a56ceccaeb2c150001b7f31c14c4a3a7129be76b6b7453b4296f7eef0";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/fa/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/fa/firefox-69.0.3.tar.bz2";
       locale = "fa";
       arch = "linux-i686";
-      sha512 = "e668003d18a987b1bc08d4736d13cd1766b4e225740995809066c65454b03ae0354a13cfd971e032e79254d6ac8d2246d94ec9eb9be807751d01c1742d3a05ca";
+      sha512 = "1898b00e28738f2c25f5aca02573b6d727d6c49a8a1e54933af1f786bfe4bf66f998e55f4058bc1bd631bf72e8efb828e286cc9857c00663fb1e2ec20fd00297";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/ff/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/ff/firefox-69.0.3.tar.bz2";
       locale = "ff";
       arch = "linux-i686";
-      sha512 = "321cab5b4d231ea2b9623dafba4fb4e0ae3e4f9b283d202ea8540daa057ed7b066dc52382b24af9b19711af0a79f5bfc8b8072f27a26941b9d6f6d7862fab306";
+      sha512 = "e50acbb9fd4935ee614e92df2470738bf0cf6db16b5b03c964d223bca9731cb1e0795dec66b77b0ba77e6316746a656e911342bd339dddf9c3bfc941aac354ef";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/fi/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/fi/firefox-69.0.3.tar.bz2";
       locale = "fi";
       arch = "linux-i686";
-      sha512 = "d63e5bca29768a6e10fa1cdea04893768df29a39382ae65c2ab64c76e921790c628f3728bf5e7b93d01eaa87af7e1e8c0464fdf9b1f562a22c3736cba27db9cc";
+      sha512 = "1f4c22cc33351b7cacf4e72aad8c4bdcd0f5898472cc6daea9b4779494f46c55fe8614691c1ffc0dc95215398bc10ea2289928f93a30f17b255943a5ed9d8d02";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/fr/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/fr/firefox-69.0.3.tar.bz2";
       locale = "fr";
       arch = "linux-i686";
-      sha512 = "be3b4191c10c8d9e001eec25d93d7b45c66cb80c5752d6d98994a3a4cafed513d527e0d707c9d4e387c1fab613d4334707a19bc728901f26b3a8a116685b13ff";
+      sha512 = "8fa8ae073efedd7f0470208151fcd7969b209b15e43b07eb0176c3e54f411b5b5e1fa8e7e2491acbae203fe4e4f5ede1b71bfc4e9b077fddb05191ad33190a2c";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/fy-NL/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/fy-NL/firefox-69.0.3.tar.bz2";
       locale = "fy-NL";
       arch = "linux-i686";
-      sha512 = "346c46c329577e990c74e5134b9bec54fb4f892c7b5e52f45a0e9d460ccdcbe8e3c8516f894c4183020c9a60ca26ce74cd3a0867afba6513bf5e005f88d73e2e";
+      sha512 = "a97e98d5dfb63e42c687cfd423479fa20b71181faa121488ecbf4471be8528f6d96cbabdc5861d6c8d40499cb0b2cb698961ddd3a26727ceb529e34a5c19bba7";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/ga-IE/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/ga-IE/firefox-69.0.3.tar.bz2";
       locale = "ga-IE";
       arch = "linux-i686";
-      sha512 = "378bc4c3bb2e9ae8c4a8eebde8508fb21d880b6d2c8f46f934383cfaf6b046fbb282e1643ea491e4349d2fda73978c9bffd1c8c22b9183896c5cbaae91d72a03";
+      sha512 = "405cd85b19447a7724e36c582d7557699059328e1b0f7715416bc6386bf7e08e7c24e555083a1af9a554b6566713798ef84826d708f28d425dabd592a24d862c";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/gd/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/gd/firefox-69.0.3.tar.bz2";
       locale = "gd";
       arch = "linux-i686";
-      sha512 = "b539a54da10439d874eb8cfb996ff5199d7467ea9f454f9d762d7094dfdec14353e12614f5bd5a9d3f7e8927ad787c254764562a96eeb4b1d0e86a4fde1f0993";
+      sha512 = "14a7cc3db0a20709ddf8e04f59998ff59acc0e56fe57f6cf8750467b49980947bf88637f8d3a5240a5f193adfd0eecfe8148ff1e5f959bbc7b435d18ad20c117";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/gl/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/gl/firefox-69.0.3.tar.bz2";
       locale = "gl";
       arch = "linux-i686";
-      sha512 = "c540869fd35a38446c3846167bdc7d9448dd2110cc2a2086cbabab133cac841a5c1b5c1fe0cb4d91c351dc78c8e32d1a11d640d5e06b0ff2ba82ac1f697383a9";
+      sha512 = "41679e6e77e49ba701dc21813625537fbe9d7869934ab7a11c66594c2fb566330cafaa3878c860fb3f921f1984487b013003cbc9049f4f4f4df2ab3cc8b91212";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/gn/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/gn/firefox-69.0.3.tar.bz2";
       locale = "gn";
       arch = "linux-i686";
-      sha512 = "c69667a0fa55ea3ce6baa9771b9fd1d79f77eec1955228e0b1702c7f19d13048400fe41459847f06a42ea57fc6a6f10ed7629c19bcff9514121331e58bc3b46e";
+      sha512 = "de8aaa7e5c3fb5db362ce1bc55823dc8bb11ec05dba8012df9fa51571643a41561009f634f81d000579e6dd7644126d2ace004715e46c8debd38e529435cf5c5";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/gu-IN/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/gu-IN/firefox-69.0.3.tar.bz2";
       locale = "gu-IN";
       arch = "linux-i686";
-      sha512 = "ee89d19d539e3738f64ab39933ca974e3c4d4f8e6ca74c9cd925165a35663738deeee2f850c898ee83a9182a9466e5a075528d8fae573cead952c5946349fc3e";
+      sha512 = "d5b8e1c4b8455527fcd648b39d81a4c8531cbdac7f75ffa4b7203473bab22b0e4eac48e183ebc72b03625ad8aa3442b551726e030dc7b719c574a2803c8edd67";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/he/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/he/firefox-69.0.3.tar.bz2";
       locale = "he";
       arch = "linux-i686";
-      sha512 = "28ea17f2930c998d240389ee4fce00344ecc53bcfaf232a6b643c76aace3b2eb443bd2dc01830d6435eabc0091ccb466279dea6df4a36511963a97b192cc30ba";
+      sha512 = "d93abeab33c9903e90e1d96777080780276c6cae8ad3e6c4680a81d69069d61521d643354b6541be2a38ebf7da853204070d96e9d3dd9eb1e1acbb5c4e850a3a";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/hi-IN/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/hi-IN/firefox-69.0.3.tar.bz2";
       locale = "hi-IN";
       arch = "linux-i686";
-      sha512 = "5f2660e0fc98ce6481f07ea118fe270e18d21088e421ce8a53f38a180c068ac6b6ecaee7bc4fad2526ecf06c9dcd60d87ef8119703d8904bef9732592b699268";
+      sha512 = "84cb76761631ce353881450afca4097e72d6e11c0d4211639b3ccd05d32c1a0ed29b36c39179b1ccefe481b4a30806f133af4e534e514d87eeaba76ee9841f51";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/hr/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/hr/firefox-69.0.3.tar.bz2";
       locale = "hr";
       arch = "linux-i686";
-      sha512 = "11517b04b45cd49a16909532d950508ad566acac98f4b464cb124952c97989c825302df84027198a7ea85c7ce227904aed7d3d229e22b8988678be7dbc2ba556";
+      sha512 = "b2e5addfa47ddd7205f40989faab19de3540e816d49e812f929bfc23fe6528fb5da6f7d4235c19f65b6e41eb045bb7f5ee092acd79ec8f0b3a26a1ef1f29b5f9";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/hsb/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/hsb/firefox-69.0.3.tar.bz2";
       locale = "hsb";
       arch = "linux-i686";
-      sha512 = "89e86cd92e70f5ae038ed967597822de420160a1c57c61d52354c94a98b4a3b3624645a1ac774916cd3049e6dc9c2fed9bafdaef28822754c8891cde3f2180e3";
+      sha512 = "17861731c9983bbed29ee56f619cedc0ab959e0dc651f7d352bb1a9981b8a69ab3ced90fd5c513c78a41f1fec721abdb17cf37708aa03cc8e2d273f32855a603";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/hu/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/hu/firefox-69.0.3.tar.bz2";
       locale = "hu";
       arch = "linux-i686";
-      sha512 = "7acaf642e8ee366af432bca7066631270d035979d210d7ce23831b54096e967a6b7e870220fcf9eab048df6e0d3bd71d2851f39382d666b305ad007147afc648";
+      sha512 = "962103a1188c7a970d56ef6a54d173e81d000d6a835d9d6e335d369df34b172a05b5e9a06aca47e7991fdd111fd9b5bf9c97ad7e0f09e6d51455991b65d1e3dc";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/hy-AM/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/hy-AM/firefox-69.0.3.tar.bz2";
       locale = "hy-AM";
       arch = "linux-i686";
-      sha512 = "0fac10d9a34f19640fd454fdb187581d2b745386b0ed40c88890a2a0b4c1336a9d07624f7faa466f75abfd60c7efccc6c7e59e2aeb0eab1e90c4868c4bf3c9c8";
+      sha512 = "b8844ce00b7a29d62f7f645e3e4804d57e00f4a540c75ecbab8a7ce5788eedb72201efe9af36e60e07fe606427010d861af29c64a8e6331c468999982e649d5b";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/ia/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/ia/firefox-69.0.3.tar.bz2";
       locale = "ia";
       arch = "linux-i686";
-      sha512 = "4ea1fe6671a8965d159e4244e610f3058ff40c1e5236cf9aa7019db0685a370084bd692cc4f9e4800e6daa701c5eb2492de4c66d9fbcad0a73f5209458b1c813";
+      sha512 = "9be3fb6592624d74e80ed770945825ffc8d5968b80519776e7782a861953aa272c4c85267a317ebb03c013a6dc1556552ca49de3de5c5956aef55e9854739a78";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/id/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/id/firefox-69.0.3.tar.bz2";
       locale = "id";
       arch = "linux-i686";
-      sha512 = "d7b214515f4d8015439c9e8c99f1d4e9a4bb8678bd3ff3310dfbe497ffa61d886afae690d42fd0ea7dd23716b3d26026a63c4a4ccb5c7ad4e8124492a05089b0";
+      sha512 = "8d66e7215a1cc77e61b7d088d53411b67d4d7cc4bf0d87bec90ef89384b8aea227d42d5c4f53f5d430fbf37da68fdbb5a63cacd4c7d755865adce5a4d9c200b5";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/is/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/is/firefox-69.0.3.tar.bz2";
       locale = "is";
       arch = "linux-i686";
-      sha512 = "ffee8ba2d33edb4e2b1f13d2140491baf53bb9965affc604da4fe2a441f5b2f402df366da303b5261e2d8a3de40b8ec54f9c675627cf7ce14098bd513868a59d";
+      sha512 = "59ba65533ac8c232174a50ecb9efd4265841569ab407ddd3b5cf7cdb94540dddd7c21f3ed0df2a09c587e133c6872b203c1cedbee5d583c2951ab16b880690ee";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/it/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/it/firefox-69.0.3.tar.bz2";
       locale = "it";
       arch = "linux-i686";
-      sha512 = "70515a2abf2dde0795a5945073f7f8065336b9922b5c25dacbfd7a165171c9c6e8d73e34259f875bcfda3fa2aff5a35563c37357f7b6e97d177b209483064c05";
+      sha512 = "1ff547596a18ab4d5e5eef0d78b49bf26e993f8498ed386d927b71dd804c169806b0d4348ad6e6da232dd1ea304ff5c3af9b7da8b360a83cbbd5592af554f365";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/ja/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/ja/firefox-69.0.3.tar.bz2";
       locale = "ja";
       arch = "linux-i686";
-      sha512 = "c2a9dafd649c7c08ebae2b5e3a6d8f38abf7105e64d2206ac7e007bbaadfcf7b60cca6259b77b22881065c885a5a88d0484f2486e37a5af689ef53ea936b99d6";
+      sha512 = "ab0eb92405bf47ac19bf7c6a25f42e12a0a9d72d03ffaa4d2b3cb6e78f4f028bf0e4df4f0805058cc46da8daba1e4d6951fee7bda52ad900646aa85b3a942a47";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/ka/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/ka/firefox-69.0.3.tar.bz2";
       locale = "ka";
       arch = "linux-i686";
-      sha512 = "f7ade5f8f34a12f22596f5f91a5876e508f40f42511a57d5ae0bf72cd9eea520f3e6f25a93ed75bc243931b2e2513067eb538798218179baffc88452986e07c5";
+      sha512 = "e75995ba7308e0633b4b62d1f5dea2e3f9c01f4aeef51ceee7cdd8f3c0291673d189c34c9817bc3e4a246890ec22e98b48666de4dbbc2f1491ec2e2524c1ae77";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/kab/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/kab/firefox-69.0.3.tar.bz2";
       locale = "kab";
       arch = "linux-i686";
-      sha512 = "17b20c0dec71766064fced196c757d6b6bd98e50d251e499edce9656d955729643e85b27492ffe965de3d5bb7693919bff4b721b34c3495fcb231adda7116c00";
+      sha512 = "789682ba0f92c9b4c514c3cc8aa51602ba1b683cee1ddf290bd6ae6009f1b205d328ec2ed7f4801c27a591f54154959a08519b670f6bd53e57bfc5df6a98c3e2";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/kk/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/kk/firefox-69.0.3.tar.bz2";
       locale = "kk";
       arch = "linux-i686";
-      sha512 = "fa1da75b80000391fe9267eff190cd6d0b152737c77425f4e553be65e09b181c909fa63c88189cd90fb34e03ac97a3379aac098211cdb50f7d82751db3bb36a3";
+      sha512 = "65473b37be0a75dffa0870767a3f81008381aa714753e94449ae422f5003ce5f7a0c3ded6f0006bd4400d4e12abbf3afbdcba409fd0a80d8f933655185ddcaea";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/km/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/km/firefox-69.0.3.tar.bz2";
       locale = "km";
       arch = "linux-i686";
-      sha512 = "f73f28f0dea884f83ab9c0e1e239485689c5aa46bf5aa88fb459c2cf4e717af02857f1858488c5c886c82f719086395f6be4f9a2802172f96a4c1fa624bc50dc";
+      sha512 = "0d01add71a3b1e0aaee175d37ab39ff98928f7e573bcf147ef2703a45c3d9660f38d76f8384d5042f0fafe4db2fcab71cc7994387ea7617f2163341b2a96476e";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/kn/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/kn/firefox-69.0.3.tar.bz2";
       locale = "kn";
       arch = "linux-i686";
-      sha512 = "e777d4c9368b87b771c3b32c9877de90c417a2612d89c88b856bedea0f139482858e48705d6a2f7845b9414d49531e9532bb13462639c36999299b4d094f6e2a";
+      sha512 = "88cecd07d841c55311141191448fa3c4210290fd127535834dfb4cc1d930a6704ad84cca7cc83383e120e31c8f3fc9a21511008633d478ad5a2635fefbbcce16";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/ko/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/ko/firefox-69.0.3.tar.bz2";
       locale = "ko";
       arch = "linux-i686";
-      sha512 = "fa22beb017404454f729f3b2edd1fcf8dc108a64daee0df17782e214440979eb0985d3c19934ed940fe650ea93c906328bda3a724a6a42967e07f37cd4ab2af4";
+      sha512 = "0d5500af71e48fe63feb03dd13a73872317b012c2cdf21f83442bb779df4d35c5580ddaee478c9f0398a2f77b80680608763fd9b59ec4531180583c9560e37d9";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/lij/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/lij/firefox-69.0.3.tar.bz2";
       locale = "lij";
       arch = "linux-i686";
-      sha512 = "974dcd6ff8970360ab11f81b1b3015bae66ad959f2158c476a539202d24eb85ae02dfa1f4178360b8215a8260ab0a2b11bf97fbcf7c73b79e3b594517530eed7";
+      sha512 = "5caaa4ebca6dac0435e29cce4a713eebb7c1abd1a87e53b861998b1cf31fd795adf361455ff2f30e4cbb126fcb8521585fefab006fa2e02730fe626b9ec301c7";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/lt/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/lt/firefox-69.0.3.tar.bz2";
       locale = "lt";
       arch = "linux-i686";
-      sha512 = "f5121f98a06ee04040412606a6023bd26307679bb50ef93e607b51b6397bcafb92d0176c3407c45a48f3e21ac111e8415a5083d7a36e942160ce4a99fd17ef6c";
+      sha512 = "0d26cfdb109b213f49a6018bfd3d80346d886f4cdca299d8d43bf4ead81db239fd7bcb160e9b4c039844b1caf1839fbaf2bc1b3d10d5af421d18ff996f754770";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/lv/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/lv/firefox-69.0.3.tar.bz2";
       locale = "lv";
       arch = "linux-i686";
-      sha512 = "df5128735ea116c025ee7161f993798bddf7a1e18ca3bac24feae3d4dd61ccec09d95a10fb19f12cd090b8645d3f0776e608628fe717deeb2e8eb9c42d1fc240";
+      sha512 = "63b676fdc29dd3b5bfb9fa8e8e34b5362b9d1befa147b901cefbec1093caff03e30debd62d9a63be82c3a71d4ea16467bbea1edd67b9fd331ca3f0c920cb3249";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/mk/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/mk/firefox-69.0.3.tar.bz2";
       locale = "mk";
       arch = "linux-i686";
-      sha512 = "ff59e4e400ed7faf2f7ae6c277083219fa8b1a6f9f84332d2639d1dea02cc7e7a7644d7af540637d299573e3abde03a884ae657fb225349e11266bf1c169b9ea";
+      sha512 = "86e36104f3be7f4d38af10ca8e4f10cd7e24a2c82a33ba5f85c7515b826523e7c0bb6d96a5e53175498169e535bf04fbca4dfc07c284528db8b0ac7b4a51e024";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/mr/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/mr/firefox-69.0.3.tar.bz2";
       locale = "mr";
       arch = "linux-i686";
-      sha512 = "4f8a55fbad666b39617f8c3fc6783631cffbc6e6dc97d8047b561d606fb7a010e422d1911df16d965a3fe2b871baf23391ab6aadb1768cedf8065807e1f31501";
+      sha512 = "4276cc4e2e0f41eab25b393cba8a9af5a36269877ed975671e53bcd802ce3a759e6f76566dc32eef83102909f2211dbab7e2c70e91714ba466dd247078540ec5";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/ms/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/ms/firefox-69.0.3.tar.bz2";
       locale = "ms";
       arch = "linux-i686";
-      sha512 = "8aead1b0d2c83e50c59e626ff77027077d26cc2fadcf702d4d825bddde58bf4163a5c5f7fc179b0cd9cad3c899b4f3e529e660e20bb6ce47a699d312bacd7b3e";
+      sha512 = "a1ca111fd63bc611579737dc2bac90dd7561c3cc6ca9ecad9d658352e77fe064906383f3c978493d4c32d165010745cb2d4bc86457380bb8332dd06eb773417a";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/my/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/my/firefox-69.0.3.tar.bz2";
       locale = "my";
       arch = "linux-i686";
-      sha512 = "e60f014d5f3fb838451541fd1a9dffeffa1150f449a38374c981dd8cb785decc72027a207cfe0e64fc550166e931f86793cb1aadcbede8656818452c36e2ebe0";
+      sha512 = "004aa55989497df902fb142ee290e7d5e716c257f7705b08a8f258af4071eba30678ce8c92ef13cb54343a2fad272993421f997cec122c7fea1cb7d650ad30c7";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/nb-NO/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/nb-NO/firefox-69.0.3.tar.bz2";
       locale = "nb-NO";
       arch = "linux-i686";
-      sha512 = "a5ce10c96f910ffe60f926599e415a30f1ae22f78cfe837140b5fb0112a5126f7fb219259eb7c1ed8c89e476ec5bcaafd17e0422f66833ba87c58c8eb62993de";
+      sha512 = "e520c6757422069b4a0074cd44a05c2dc87bfad34d039a9afb03590960589cc848ad256f780c28144f2c2f0cb9723c0719bd7f9f31cd32694631d58799f836d3";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/ne-NP/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/ne-NP/firefox-69.0.3.tar.bz2";
       locale = "ne-NP";
       arch = "linux-i686";
-      sha512 = "b1e90bb61b75dafa61653a340bd80331d0c4a93d5aaa41ad944741c056acc62b16d2243a6618c99d3c9f69b6bb6993cc509476052973cf68596f7bbf4577f10d";
+      sha512 = "e4a19283f0d4b574026158a3ec55fe2545ec66415fef944d96008b98785ac2d026cc3d161342f7e42f05f9d847da91a341ecb1522867bb88f9ebaa4a322cf7c0";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/nl/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/nl/firefox-69.0.3.tar.bz2";
       locale = "nl";
       arch = "linux-i686";
-      sha512 = "5ba6a608aaa0125995c5e4d8f62f4e61a48159a60632988c0adfbd63d90c957fffa2517cc13633fe3257a60bfec6281d5550f0332810ee1aa75400eedb1d598e";
+      sha512 = "683886ea0b63ceaa7b58866d58efb38587d4a146840bf7779226527d033eafec43cf9ad4de9328105c6e955a27b0b319686ec5dac6a8f497714107995660fe98";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/nn-NO/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/nn-NO/firefox-69.0.3.tar.bz2";
       locale = "nn-NO";
       arch = "linux-i686";
-      sha512 = "f8f5325e0d724c006a83ba41e4232463c4913753280b508c38c505e79c46029a7fe8ddb9219acdd80ee5c84b31a759a54ad961b6e37d780db7df5b527242a72f";
+      sha512 = "7728965c0bf1e51b36738665057369551a11e3ef7bf0e6ca12182c547fc8bb7337265f4ddf549d3aeed648df7d4e67036a2866f88463cd791b7f8bfaed6c7e4c";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/oc/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/oc/firefox-69.0.3.tar.bz2";
       locale = "oc";
       arch = "linux-i686";
-      sha512 = "1c2940a380f4d58cc86be0946ca437e29fbf3072b1601402831faccdbc3eac85b95d435257f818b07bf1881dae618c619fe2453b8851bdf0796d907c609ea69a";
+      sha512 = "4cbbb381e0b9e3a6fff9a9562543d83c779057aacc134b02a25b705c162ea0c9cf34d8913c8d14982745054769624350dbe958e03167ed524eaa67b53952c69b";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/pa-IN/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/pa-IN/firefox-69.0.3.tar.bz2";
       locale = "pa-IN";
       arch = "linux-i686";
-      sha512 = "215759a9748edaef6720f3c9146e610ac067f9e92f9395ca7097607692801ac56f1d4c8f02de03307144d04bc54345239e1a92470d4b6a0a16a886e5899e9aea";
+      sha512 = "fcfa22bf159220e3f964eec709df9f324bcf9e3b84b38f043a23b50b96555ea91c359e5e40d20a1041de9a2340d46b9680f3dfe78d29a2da8a669b69fd1fc9d9";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/pl/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/pl/firefox-69.0.3.tar.bz2";
       locale = "pl";
       arch = "linux-i686";
-      sha512 = "fea49ac1dd08b0de8ebf4b64b026ad1511661a92cb49b3e600917a37a4f7e8b920dddf6e50252b53c6edf74d5d373b770247632886689d87a1c489b8d0c361dc";
+      sha512 = "e16d9daef66932bb19529f34bf01861d261ec96dc520fca371760d828455a07fb9e329954ea1246a6a7af0e3722f55e11aebae4499280511d09f2423896257a6";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/pt-BR/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/pt-BR/firefox-69.0.3.tar.bz2";
       locale = "pt-BR";
       arch = "linux-i686";
-      sha512 = "f9fb77f1165f3230408a620cda6df1e0ab3fe749f34c5a8e33e8de52764e08568ca3e642c49b9eac33c52f7d33bb41a7df2735ea0b5960e64d16d3c9f1b35b28";
+      sha512 = "c2f80f905b5f3a8c5c17ac4400128ff41c57c1ece27778ce9f264bb6afca97fecfb25ecf78aae40688fbe2b19d8496265c151ae9126c6f3da57e10b8c02d95cc";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/pt-PT/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/pt-PT/firefox-69.0.3.tar.bz2";
       locale = "pt-PT";
       arch = "linux-i686";
-      sha512 = "23d029b3187a6de32037aaf0872c4f33de4664eca779d9fc7c10b2aac04274905aaff61542a0686dd50e56c60ff2db56ff981a0124eaa268dda27d74db8f56f6";
+      sha512 = "91a22ce4e63bf800d1755b543af365d3e136ef73b45f00f9ec6a5ab546b757103d1ce27a5a776b92c7eca4978c106cf0084f93c86161a2d521136c63243ed8d4";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/rm/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/rm/firefox-69.0.3.tar.bz2";
       locale = "rm";
       arch = "linux-i686";
-      sha512 = "cfd45aae4671eb2c4bca7d397b5ea5987f092d99944adf6c3e66ec4b40f044ee072ad72fab5e62acd13b2990ea6bb50eb6dd42abfd735393a77d959a626eb1be";
+      sha512 = "b759d5199c3181196d9a9b14a883e98569d3164dc8f4f4f3e5f0709956030561b34925f514077d04649abc445944c586ac6e5d20f772c4ae38a6db1fee78c7ca";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/ro/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/ro/firefox-69.0.3.tar.bz2";
       locale = "ro";
       arch = "linux-i686";
-      sha512 = "2ac00a6503443b1d46327eccd94b97afd2a4fb7ec7ed108b3098c98a3f9da3fbef949d821274b596dd9b5c243396056bf50c6a21a854de9e91bb2f2a8cf71749";
+      sha512 = "dd92b2a947332bbdcf935e2b2c9c266f053f1ae66f5d4035fea1545355854267febfa77a289b0acd44ca137915a08cb3e617c6c3fbe74dc5ad99367db63ea7c4";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/ru/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/ru/firefox-69.0.3.tar.bz2";
       locale = "ru";
       arch = "linux-i686";
-      sha512 = "17514d91496849a32fa830abe5cad8ebfa23da496af57d6c79ab46d7dc0a9c6f25af7969b23ead52f7a56385a4d22cd32503ad26d87584031aa080b689ab4e9e";
+      sha512 = "fe0e5703a1bd338264cfa0bc5f052fd794b2423dbefb2af5e4b3e7c17bad5ab7666f39dbb9dac00c67316e7b66231a18fd605d376a1f8cc0e10a6db5b8ebbcb5";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/si/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/si/firefox-69.0.3.tar.bz2";
       locale = "si";
       arch = "linux-i686";
-      sha512 = "cfa2527b657b6136a25bc4edbd594b0353c8e2072f147da3be0d3bfd11ae1082252de9a5fafc2d0deb2fb2815c5e8e3a2426685976b4711a4de0cfa02ee62099";
+      sha512 = "e160be5ff5fc623e2b89ed6e4725cde8ae727e5bc57bbca772f768bf3a6ce34471d6c42e78d22ebb3c3365f3a7ae4aa4cd83559d235298db766bef58c9aaff8d";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/sk/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/sk/firefox-69.0.3.tar.bz2";
       locale = "sk";
       arch = "linux-i686";
-      sha512 = "1f38bb9237e7937b2c152204bb0403030e1fe05e6b6fc7bf28168eff1caae4204b4b469ac36ba04633ecfbaba17141d11167cd7f49943322e4fc7444f8f38785";
+      sha512 = "e14cc6fe4fe33bab8c4941fd63ef241f7812df57aa9ffbcc5d64eaa6c1c50649f967536ff8a65ee668397e9ac0c03fceb6b62b6f5892d2f72bafdab7d6e8fd59";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/sl/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/sl/firefox-69.0.3.tar.bz2";
       locale = "sl";
       arch = "linux-i686";
-      sha512 = "76a01cdae11ad8364cf32f1cb7580d728954b7a2d6944a8b1af49cef282b45a5727093723b34ffe3d488d8ec24925b88622afeb966008df4bfba8d495d2919f8";
+      sha512 = "1b083ae40ea849237b09e98bc727e09366b5d6d87d863c60c8d40e3f1e56feeb21089724b37200cbdd980edfb9522b6e757fc790e1f77c18bf8d0351f5325176";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/son/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/son/firefox-69.0.3.tar.bz2";
       locale = "son";
       arch = "linux-i686";
-      sha512 = "9bbbb4f9062e700dbae41df85bba28aeb99aeb73850e02cdecbdde4bca3fcb6808cd1079a8102ca9279ff5f2349418414c958ff316dee9a05fa8bd8bb9d499ba";
+      sha512 = "c767b5e4dbe35113e91481173b4def4e64cebc80685d2add42ab2c48a3e4de13c056b97151a00ea90c0cc0d0b0ec015dfb9c5f067a56ebf57619f0f6b0cf9443";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/sq/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/sq/firefox-69.0.3.tar.bz2";
       locale = "sq";
       arch = "linux-i686";
-      sha512 = "396e93b74ca2a00a57569322d4d7874c8bb29b326003726d5c4ee0e3db22d6504b1d73232ee3120b3a6f7f5b7244d5c98e441cd0d8e190c6d5004e1971ee08d6";
+      sha512 = "bfccc4eab028d83ec7596df7be1866871f6e4b28237857bbfab651583de81a4de013b1c0aacb57f33c5f6e8a07a11f7873724e67fed2ffc65e3912495d20e3d7";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/sr/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/sr/firefox-69.0.3.tar.bz2";
       locale = "sr";
       arch = "linux-i686";
-      sha512 = "8322797d3ede9d475a4b4b45472d513e3a2d6cb052a7645f0bc683e9df0fbba4bccf5fdbedb56e4136df1a4a1c5ac9b7aed49480aa6c8607fd5387bb5c50f0f7";
+      sha512 = "32cacda962d181c387afe2fa4e4dfcc9662ebdc2147aea4eac4e3b28fd161576a6201bf0a73319cf7ce7b84ddf45aa633a7eb7f47d93f96643b694ef80a5b95c";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/sv-SE/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/sv-SE/firefox-69.0.3.tar.bz2";
       locale = "sv-SE";
       arch = "linux-i686";
-      sha512 = "01550f47dcb1dd9fe5cf6fb00098ff910e71e0c1a58f9c8956f97de47cb67527df8e14a8b82fc878aed1ebba50e99183285252269c8d158e6e11ede5a5240073";
+      sha512 = "fe7b495d404e42e331fe0b054b13010a5cee0296ed32aa422ac986cff95ca042b7b49a2fc486bc16ac52348c20b0137ec082af984fca4047900a118ea3785680";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/ta/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/ta/firefox-69.0.3.tar.bz2";
       locale = "ta";
       arch = "linux-i686";
-      sha512 = "3acfdcc73aab0ecda77f96fd37ae9643c619a14b1a9d88f6058d0b16e000352680d39e6e37498b62e234385c60d2ab1224943ea057b069a5b492cea24ba4a37f";
+      sha512 = "57ccb35514188437342e7a765c108939b2be4227312dc8cc0b1737f982669a8e6025906ef2c81a76edeaee45f37c37b67eed4a74963971d28ca0209663893964";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/te/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/te/firefox-69.0.3.tar.bz2";
       locale = "te";
       arch = "linux-i686";
-      sha512 = "768926b2fcf050675d3e9d915fd336d5c85f9e73a4a27e33bca7b78cc5161a0f142134fc8c0dac18f6cd47c309b1c90d5f21b8136075becb92e3f4e3507f6731";
+      sha512 = "9e56af41d26aca3a0309d9028463eec5ec419198263380cf6b48900aadde9eb89610e1257306569d0506d5a25fc3d251eefeb32e845834624b0a1d5528a61c40";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/th/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/th/firefox-69.0.3.tar.bz2";
       locale = "th";
       arch = "linux-i686";
-      sha512 = "d6b23302197682eb9c4c3323ee3a385c14844889adc8b82b9d6df837bc429b07ccb1c4c4ee5b383f1571a46a900b8c95eebd52649f118d716673f0be4cc8d0ae";
+      sha512 = "224847d8541b6de75041e6c3ad940905e873447a2cc648b8a710a459889fbfe983914d931ddd9153ffe297a34769e4a2505f31ff6ac99efb8f20a35ead8a8362";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/tr/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/tr/firefox-69.0.3.tar.bz2";
       locale = "tr";
       arch = "linux-i686";
-      sha512 = "7f3ea40a95b093191f3a83f29b2616f99f45bcdb5de5a796dd3d0c10b08317d5e39a63133436e9109a39c76846163a46b9be1b16c6b22059176f5f8c902c8046";
+      sha512 = "83b404e56fc61c94ecba1e10952924c324f3a90d33911b6a2e3a0dd212f2c6f5fa1b0c1db2a6ffe53f0c1cc246975bc473a56f181c480a624d1c38fc339d1070";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/uk/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/uk/firefox-69.0.3.tar.bz2";
       locale = "uk";
       arch = "linux-i686";
-      sha512 = "3c09c74b77226548dc5842fe67990f69b89a6dec5f86f4bcf98cc7a04ec8810e55e988350c231b951c96d3005c86e45a27e9fc507acd1855a86c42ce8aeb3194";
+      sha512 = "52247a9ddf846916c8f6c508ab300434dfca6555a728b1f9988071286c482da02b82f814af2dd25339c0d4331739f24986fac530a8d7af6d0c5aa1a76d1a7dd9";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/ur/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/ur/firefox-69.0.3.tar.bz2";
       locale = "ur";
       arch = "linux-i686";
-      sha512 = "098a78e40511e2ab7d2b093da2c34867b46fdf8f9bf7ee123641149da5ca11cb9ab8aa9be2665bc58521fd1d7b3ab1a05a28c78ba15bec9ed15aebe838014d79";
+      sha512 = "43f2b5f7eb1475811fecfc593d4d937df5cafe0ece451911d5df9bed37666ddeb4f9c6aa9469b26a7979c10d6993462dd2116cfeead008d9b851c6fa81e2c67c";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/uz/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/uz/firefox-69.0.3.tar.bz2";
       locale = "uz";
       arch = "linux-i686";
-      sha512 = "9a9d1c10a787e69afc67d352fe5626993b23a4d04c17463e80001350dfbd0703af1793dbe5040e6614de268ec1d7d3789fc0363635d1bc773a7a6da94bb2778c";
+      sha512 = "0dcdbae85cddbfc8d75c4045441feae8041e8b5e2a4b39ec470f2d396f56dd2cbd2afb7dd476f60c9e058617df6df7c3ce69311f255e97475cfaa9397f4cb9b0";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/vi/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/vi/firefox-69.0.3.tar.bz2";
       locale = "vi";
       arch = "linux-i686";
-      sha512 = "18fb0259a310543991eccb796debfb156a77a942cb94264105526f5637c9d39b21fc033e62c837d41b3b316732caa6d3118abfc48ac0b3188c8a995dac95c828";
+      sha512 = "50839f5d1d0ca545e9f59d588d54a5082c113c6cc38bbda10639c6971a24b6778572d382faca5d5a5e3b0d07ac674e1103f8410ca6064603c99ac6fb50d1171a";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/xh/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/xh/firefox-69.0.3.tar.bz2";
       locale = "xh";
       arch = "linux-i686";
-      sha512 = "ef8008332ec10d03a24928e13c01bb9bf6c75efd9a96e992d00dae4ffb250d054724752189bcc87c88edf502002130af626082b4320ca644de7da10b84306a44";
+      sha512 = "4a93c069ff8c65de3d019d0be1053af691d691df871fd823d1f19e26baf4e293a8ac31bdb3795ca43de2a9781d7871d012fd05ed96e529fc7f025b337351ef32";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/zh-CN/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/zh-CN/firefox-69.0.3.tar.bz2";
       locale = "zh-CN";
       arch = "linux-i686";
-      sha512 = "55920dcac08a969e5db550fe22c419043011301bc9d7863bbd0744350f267d66cfd6deb63de8690ad363d047570a5e9e8354d649730dcc7bc2570b6e409f0f98";
+      sha512 = "286df476600bba5884c506766c41a6cd8e990ab36cc7a0314d6fc5aaaf25c8cc89e618dbcfc64bc8a04de381716884008ca9f0adf32cb517618738142f50f9cf";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.2/linux-i686/zh-TW/firefox-69.0.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/firefox/releases/69.0.3/linux-i686/zh-TW/firefox-69.0.3.tar.bz2";
       locale = "zh-TW";
       arch = "linux-i686";
-      sha512 = "96677bf71dd3ecf7466fcc8b6b7fb41470634a7c1eae4662c6f6a509f3f97ebfddae10d28e3d575a2caa573996fcd386359244860e2962b0c345fb7cb8591be9";
+      sha512 = "7c958ec521b9d261a53e2713efd1e133a01169d5c4c6e58bacb67e04543c42cda4db5319c193f6541054931289065d8465c11b9086ff803659dbf55796e285d5";
     }
     ];
 }
