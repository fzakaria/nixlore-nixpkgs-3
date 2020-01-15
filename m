From: "Yorick van Pelt" <yorick@yorickvanpelt.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Sort the maintainer-list
Date: Wed, 15 Jan 2020 19:08:44 +0000
Message-ID: <77784.patch.58631c4258a7@nixpkgs.nixlore.dev>
In-Reply-To: <77784@nixpkgs.nixlore.dev>
References: <77784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77784/commits/58631c4258a7e93060d4c9fb5195827ef69b4485
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 934 ++++++++++++++++----------------
 1 file changed, 460 insertions(+), 474 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index bdeed800890f..ef71267b4a65 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -41,20 +41,20 @@
   */
 {
   "00-matt" = {
-    name = "Matt Smith";
     email = "matt@offtopica.uk";
     github = "00-matt";
     githubId = 48835712;
+    name = "Matt Smith";
   };
   "0x4A6F" = {
     email = "0x4A6F@shackspace.de";
-    name = "Joachim Ernst";
     github = "0x4A6F";
     githubId = 9675338;
     keys = [{
-      longkeyid = "rsa8192/0x87027528B006D66D";
       fingerprint = "F466 A548 AD3F C1F1 8C88  4576 8702 7528 B006 D66D";
+      longkeyid = "rsa8192/0x87027528B006D66D";
     }];
+    name = "Joachim Ernst";
   };
   "1000101" = {
     email = "jan.hrnko@satoshilabs.com";
@@ -96,11 +96,11 @@
     email = "ashish.is@lostca.se";
     github = "wahjava";
     githubId = 2255192;
-    name = "Ashish SHUKLA";
     keys = [{
-      longkeyid = "rsa4096/0xC746CFA9E74FA4B0";
       fingerprint = "F682 CDCC 39DC 0FEA E116  20B6 C746 CFA9 E74F A4B0";
+      longkeyid = "rsa4096/0xC746CFA9E74FA4B0";
     }];
+    name = "Ashish SHUKLA";
   };
   abbradar = {
     email = "ab@fmap.me";
@@ -266,22 +266,17 @@
     githubId = 4732885;
     name = "Ivan Jager";
   };
-  ajs124 = {
-    email = "nix@ajs124.de";
-    github = "ajs124";
-    githubId = 1229027;
-    name = "Andreas Schrägle";
-  };
   ajgrf = {
     email = "a@ajgrf.com";
     github = "ajgrf";
     githubId = 10733175;
     name = "Alex Griffin";
   };
-  ak = {
-    email = "ak@formalprivacy.com";
-    github = "alexanderkjeldaas";
-    name = "Alexander Kjeldaas";
+  ajs124 = {
+    email = "nix@ajs124.de";
+    github = "ajs124";
+    githubId = 1229027;
+    name = "Andreas Schrägle";
   };
   akavel = {
     email = "czapkofan@gmail.com";
@@ -301,6 +296,11 @@
     githubId = 1318982;
     name = "Anders Claesson";
   };
+  ak = {
+    email = "ak@formalprivacy.com";
+    github = "alexanderkjeldaas";
+    name = "Alexander Kjeldaas";
+  };
   akru = {
     email = "mail@akru.me";
     github = "akru";
@@ -372,11 +372,11 @@
     email = "alva@skogen.is";
     github = "fjallarefur";
     githubId = 42881386;
-    name = "Alva";
     keys = [{
-      longkeyid = "ed25519/0xF53E323342F7A6D3";
       fingerprint = "B422 CFB1 C9EF 73F7 E1E2 698D F53E 3233 42F7 A6D3A";
+      longkeyid = "ed25519/0xF53E323342F7A6D3";
     }];
+    name = "Alva";
   };
   amar1729 = {
     email = "amar.paul16@gmail.com";
@@ -464,18 +464,18 @@
     githubId = 7112447;
     name = "Andre S. Ramos";
   };
-  andrew-d = {
-    email = "andrew@du.nham.ca";
-    github = "andrew-d";
-    githubId = 1079173;
-    name = "Andrew Dunham";
-  };
   andrewchambers = {
     email = "ac@acha.ninja";
     github = "andrewchambers";
     githubId = 962885;
     name = "Andrew Chambers";
   };
+  andrew-d = {
+    email = "andrew@du.nham.ca";
+    github = "andrew-d";
+    githubId = 1079173;
+    name = "Andrew Dunham";
+  };
   andrewrk = {
     email = "superjoe30@gmail.com";
     github = "andrewrk";
@@ -604,11 +604,11 @@
     email = "me@artem.ist";
     github = "artemist";
     githubId = 1226638;
-    name = "Artemis Tosini";
     keys = [{
-      longkeyid = "rsa4096/0x4FDC96F161E7BA8A";
       fingerprint = "3D2B B230 F9FA F0C5 1832  46DD 4FDC 96F1 61E7 BA8A";
+      longkeyid = "rsa4096/0x4FDC96F161E7BA8A";
     }];
+    name = "Artemis Tosini";
   };
   arthur = {
     email = "me@arthur.li";
@@ -699,26 +699,26 @@
     githubId = 1217745;
     name = "Aldwin Vlasblom";
   };
+  averelld = {
+    email = "averell+nixos@rxd4.com";
+    github = "averelld";
+    name = "averelld";
+  };
   avery = {
     email = "averyl+nixos@protonmail.com";
     github = "AveryLychee";
     githubId = 9147625;
     name = "Avery Lychee";
   };
-  averelld = {
-    email = "averell+nixos@rxd4.com";
-    github = "averelld";
-    name = "averelld";
-  };
   avitex = {
     email = "theavitex@gmail.com";
     github = "avitex";
     githubId = 5110816;
-    name = "avitex";
     keys = [{
-      longkeyid = "rsa4096/0x8B366C443CABE942";
       fingerprint = "271E 136C 178E 06FA EA4E  B854 8B36 6C44 3CAB E942";
+      longkeyid = "rsa4096/0x8B366C443CABE942";
     }];
+    name = "avitex";
   };
   avnik = {
     email = "avn@avnik.info";
@@ -742,11 +742,11 @@
     email = "fabianm88@gmail.com";
     github = "B4dM4n";
     githubId = 448169;
-    name = "Fabian Möller";
     keys = [{
-      longkeyid = "rsa4096/0x754B5C0963C42C5";
       fingerprint = "6309 E212 29D4 DA30 AF24  BDED 754B 5C09 63C4 2C50";
+      longkeyid = "rsa4096/0x754B5C0963C42C5";
     }];
+    name = "Fabian Möller";
   };
   babariviere = {
     email = "babathriviere@gmail.com";
@@ -1085,16 +1085,17 @@
     email = "cab404@mailbox.org";
     github = "cab404";
     githubId = 6453661;
-    name = "Vladimir Serov";
     keys = [
-      # compare with https://keybase.io/cab404
-      { longkeyid = "1BB96810926F4E715DEF567E6BA7C26C3FDF7BB3";
+      {
         fingerprint = "rsa3072/0xCBDECF658C38079E";
+        longkeyid = "1BB96810926F4E715DEF567E6BA7C26C3FDF7BB3";
       }
-      { longkeyid = "1EBC648C64D6045463013B3EB7EFFC271D55DB8A";
+      {
         fingerprint = "ed25519/0xB7EFFC271D55DB8A";
+        longkeyid = "1EBC648C64D6045463013B3EB7EFFC271D55DB8A";
       }
     ];
+    name = "Vladimir Serov";
   };
   calbrecht = {
     email = "christian.albrecht@mayflower.de";
@@ -1133,10 +1134,10 @@
     name = "Andrew Cann";
   };
   cap = {
-    name = "cap";
     email = "nixos_xasenw9@digitalpostkasten.de";
     github = "scaredmushroom";
     githubId = 45340040;
+    name = "cap";
   };
   carlosdagos = {
     email = "m@cdagostino.io";
@@ -1216,18 +1217,18 @@
     githubId = 1762540;
     name = "Changlin Li";
   };
-  CharlesHD = {
-    email = "charleshdespointes@gmail.com";
-    github = "CharlesHD";
-    githubId = 6608071;
-    name = "Charles Huyghues-Despointes";
-  };
   chaoflow = {
     email = "flo@chaoflow.net";
     github = "chaoflow";
     githubId = 89596;
     name = "Florian Friesdorf";
   };
+  CharlesHD = {
+    email = "charleshdespointes@gmail.com";
+    github = "CharlesHD";
+    githubId = 6608071;
+    name = "Charles Huyghues-Despointes";
+  };
   chattered = {
     email = "me@philscotted.com";
     name = "Phil Scott";
@@ -1274,12 +1275,6 @@
     githubId = 538538;
     name = "Bryan Richter";
   };
-  chris-martin = {
-    email = "ch.martin@gmail.com";
-    github = "chris-martin";
-    githubId = 399718;
-    name = "Chris Martin";
-  };
   chrisaw = {
     email = "home@chrisaw.com";
     github = "cawilliamson";
@@ -1292,6 +1287,12 @@
     githubId = 811527;
     name = "Christopher Jefferson";
   };
+  chris-martin = {
+    email = "ch.martin@gmail.com";
+    github = "chris-martin";
+    githubId = 399718;
+    name = "Chris Martin";
+  };
   chrisrosset = {
     email = "chris@rosset.org.uk";
     github = "chrisrosset";
@@ -1322,16 +1323,6 @@
     githubId = 25088352;
     name = "Christian Kögler";
   };
-  kampka = {
-    email = "christian@kampka.net";
-    github = "kampka";
-    githubId = 422412;
-    name = "Christian Kampka";
-    keys = [{
-      longkeyid = "ed25519/0x1CBE9645DD68E915";
-      fingerprint = "F7FA 0BD0 8775 337C F6AB  4A14 1CBE 9645 DD68 E915";
-    }];
-  };
   ckauhaus = {
     email = "kc@flyingcircus.io";
     github = "ckauhaus";
@@ -1409,6 +1400,12 @@
     githubId = 5684605;
     name = "Cole Scott";
   };
+  contrun = {
+    email = "uuuuuu@protonmail.com";
+    github = "contrun";
+    githubId = 32609395;
+    name = "B YI";
+  };
   copumpkin = {
     email = "pumpkingod@gmail.com";
     github = "copumpkin";
@@ -1433,12 +1430,6 @@
     githubId = 1740337;
     name = "Chris Ostrouchov";
   };
-  contrun = {
-    email = "uuuuuu@protonmail.com";
-    github = "contrun";
-    githubId = 32609395;
-    name = "B YI";
-  };
   couchemar = {
     email = "couchemar@yandex.ru";
     github = "couchemar";
@@ -1508,35 +1499,27 @@
     email = "stefan.mihaila@pm.me";
     github = "stefan-mihaila";
     githubId = 2217136;
-    name = "Ștefan D. Mihăilă";
     keys = [
-      { longkeyid = "rsa4096/6E68A39BF16A3ECB";
+      {
         fingerprint = "CBC9 C7CC 51F0 4A61 3901 C723 6E68 A39B F16A 3ECB";
+        longkeyid = "rsa4096/6E68A39BF16A3ECB";
       }
-      { longkeyid = "rsa4096/6220AD7846220A52";
+      {
         fingerprint = "7EAB 1447 5BBA 7DDE 7092 7276 6220 AD78 4622 0A52";
+        longkeyid = "rsa4096/6220AD7846220A52";
       }
     ];
-  };
-  d-goldin = {
-    email = "dgoldin+github@protonmail.ch";
-    github = "d-goldin";
-    githubId = 43349662;
-    name = "Dima";
-    keys = [{
-      longkeyid = "rsa4096/BAB1D15FB7B4D4CE";
-      fingerprint = "1C4E F4FE 7F8E D8B7 1E88 CCDF BAB1 D15F B7B4 D4CE";
-    }];
+    name = "Ștefan D. Mihăilă";
   };
   dadada = {
-    name = "dadada";
     email = "dadada@dadada.li";
     github = "dadada";
     githubId = 7216772;
     keys = [{
-      longkeyid = "ed25519/0xEEB8D1CE62C4DFEA";
       fingerprint = "D68C 8469 5C08 7E0F 733A  28D0 EEB8 D1CE 62C4 DFEA";
+      longkeyid = "ed25519/0xEEB8D1CE62C4DFEA";
     }];
+    name = "dadada";
   };
   dalance = {
     email = "dalance@gmail.com";
@@ -1623,11 +1606,11 @@
     email = "nix@david.davidtw.co";
     github = "davidtwco";
     githubId = 1295100;
-    name = "David Wood";
     keys = [{
-      longkeyid = "rsa4096/0x01760B4F9F53F154";
       fingerprint = "5B08 313C 6853 E5BF FA91  A817 0176 0B4F 9F53 F154";
+      longkeyid = "rsa4096/0x01760B4F9F53F154";
     }];
+    name = "David Wood";
   };
   davorb = {
     email = "davor@davor.se";
@@ -1666,10 +1649,10 @@
     name = "Kosyrev Serge";
   };
   delan = {
-    name = "Delan Azabani";
     email = "delan@azabani.com";
     github = "delan";
     githubId = 465303;
+    name = "Delan Azabani";
   };
   delroth = {
     email = "delroth@gmail.com";
@@ -1730,7 +1713,7 @@
     name = "Didier J. Devroye";
   };
   devhell = {
-    email = "\"^\"@regexmail.net";
+    email = ''"^"@regexmail.net'';
     github = "devhell";
     githubId = 896182;
     name = "devhell";
@@ -1753,6 +1736,16 @@
     githubId = 4708206;
     name = "Daniel Fox Franke";
   };
+  d-goldin = {
+    email = "dgoldin+github@protonmail.ch";
+    github = "d-goldin";
+    githubId = 43349662;
+    keys = [{
+      fingerprint = "1C4E F4FE 7F8E D8B7 1E88 CCDF BAB1 D15F B7B4 D4CE";
+      longkeyid = "rsa4096/BAB1D15FB7B4D4CE";
+    }];
+    name = "Dima";
+  };
   dgonyeo = {
     email = "derek@gonyeo.com";
     github = "dgonyeo";
@@ -1903,21 +1896,21 @@
     email = "w@wdtz.org";
     github = "dtzWill";
     githubId = 817330;
-    name = "Will Dietz";
     keys = [{
-      longkeyid = "rsa4096/0xFD42C7D0D41494C8";
       fingerprint = "389A 78CB CD88 5E0C 4701  DEB9 FD42 C7D0 D414 94C8";
+      longkeyid = "rsa4096/0xFD42C7D0D41494C8";
     }];
+    name = "Will Dietz";
   };
   dump_stack = {
     email = "root@dumpstack.io";
     github = "jollheef";
     githubId = 1749762;
-    name = "Mikhail Klementev";
     keys = [{
-      longkeyid = "rsa4096/0x1525585D1B43C62A";
       fingerprint = "5DD7 C6F6 0630 F08E DAE7  4711 1525 585D 1B43 C62A";
+      longkeyid = "rsa4096/0x1525585D1B43C62A";
     }];
+    name = "Mikhail Klementev";
   };
   dxf = {
     email = "dingxiangfei2009@gmail.com";
@@ -1942,12 +1935,6 @@
     githubId = 15128988;
     name = "Maksim Dzabraev";
   };
-  e-user = {
-    email = "nixos@sodosopa.io";
-    github = "e-user";
-    githubId = 93086;
-    name = "Alexander Kahl";
-  };
   eadwu = {
     email = "edmund.wu@protonmail.com";
     github = "eadwu";
@@ -1995,30 +1982,6 @@
     githubId = 50854;
     name = "edef";
   };
-  emantor = {
-    email = "rouven+nixos@czerwinskis.de";
-    github = "emantor";
-    githubId = 934284;
-    name = "Rouven Czerwinski";
-  };
-  embr = {
-    email = "hi@liclac.eu";
-    github = "liclac";
-    githubId = 428026;
-    name = "embr";
-  };
-  emily = {
-    email = "nixpkgs@emily.moe";
-    github = "emilazy";
-    githubId = 18535642;
-    name = "Emily";
-  };
-  endocrimes = {
-    email = "dani@builds.terrible.systems";
-    github = "endocrimes";
-    githubId = 1330683;
-    name = "Danielle Lancashire";
-  };
   ederoyd46 = {
     email = "matt@ederoyd.co.uk";
     github = "ederoyd46";
@@ -2057,7 +2020,7 @@
   };
   ehmry = {
     email = "ehmry@posteo.net";
-    github= "ehmry";
+    github = "ehmry";
     githubId = 537775;
     name = "Emery Hemingway";
   };
@@ -2133,6 +2096,24 @@
     githubId = 57923898;
     name = "Elyhaka";
   };
+  emantor = {
+    email = "rouven+nixos@czerwinskis.de";
+    github = "emantor";
+    githubId = 934284;
+    name = "Rouven Czerwinski";
+  };
+  embr = {
+    email = "hi@liclac.eu";
+    github = "liclac";
+    githubId = 428026;
+    name = "embr";
+  };
+  emily = {
+    email = "nixpkgs@emily.moe";
+    github = "emilazy";
+    githubId = 18535642;
+    name = "Emily";
+  };
   emmanuelrosa = {
     email = "emmanuel_rosa@aol.com";
     github = "emmanuelrosa";
@@ -2144,11 +2125,17 @@
     githubId = 231483;
     name = "Jack Kelly";
   };
+  endocrimes = {
+    email = "dani@builds.terrible.systems";
+    github = "endocrimes";
+    githubId = 1330683;
+    name = "Danielle Lancashire";
+  };
   enorris = {
-      name = "Eric Norris";
-      email = "erictnorris@gmail.com";
-      github = "ericnorris";
-      githubId = 1906605;
+    email = "erictnorris@gmail.com";
+    github = "ericnorris";
+    githubId = 1906605;
+    name = "Eric Norris";
   };
   Enteee = {
     email = "nix@duckpond.ch";
@@ -2222,11 +2209,11 @@
     email = "justin.humm@posteo.de";
     github = "erictapen";
     githubId = 11532355;
-    name = "Justin Humm";
     keys = [{
-      longkeyid = "rsa4096/0x438871E000AA178E";
       fingerprint = "984E 4BAD 9127 4D0E AE47  FF03 4388 71E0 00AA 178E";
+      longkeyid = "rsa4096/0x438871E000AA178E";
     }];
+    name = "Justin Humm";
   };
   erikryb = {
     email = "erik.rybakken@math.ntnu.no";
@@ -2271,11 +2258,17 @@
     email = "elis@hirwing.se";
     github = "etu";
     githubId = 461970;
-    name = "Elis Hirwing";
     keys = [{
-      longkeyid = "rsa4096/0xD57EFA625C9A925F";
       fingerprint = "67FE 98F2 8C44 CF22 1828  E12F D57E FA62 5C9A 925F";
+      longkeyid = "rsa4096/0xD57EFA625C9A925F";
     }];
+    name = "Elis Hirwing";
+  };
+  e-user = {
+    email = "nixos@sodosopa.io";
+    github = "e-user";
+    githubId = 93086;
+    name = "Alexander Kahl";
   };
   evanjs = {
     email = "evanjsx@gmail.com";
@@ -2331,12 +2324,6 @@
     githubId = 25955146;
     name = "eyJhb";
   };
-  f--t = {
-    email = "git@f-t.me";
-    github = "f--t";
-    githubId = 2817965;
-    name = "f--t";
-  };
   fadenb = {
     email = "tristan.helmich+nixos@gmail.com";
     github = "fadenb";
@@ -2381,11 +2368,11 @@
     email = "brightone@protonmail.com";
     github = "filalex77";
     githubId = 12615679;
-    name = "Oleksii Filonenko";
     keys = [{
-      longkeyid = "rsa3072/0xA1BC8428323ECFE8";
       fingerprint = "F549 3B7F 9372 5578 FDD3  D0B8 A1BC 8428 323E CFE8";
+      longkeyid = "rsa3072/0xA1BC8428323ECFE8";
     }];
+    name = "Oleksii Filonenko";
   };
   FireyFly = {
     email = "nix@firefly.nu";
@@ -2397,11 +2384,11 @@
     email = "flakebi@t-online.de";
     github = "Flakebi";
     githubId = 6499211;
-    name = "Sebastian Neubauer";
     keys = [{
-      longkeyid = "rsa4096/0xECC755EE583C1672";
       fingerprint = "2F93 661D AC17 EA98 A104  F780 ECC7 55EE 583C 1672";
+      longkeyid = "rsa4096/0xECC755EE583C1672";
     }];
+    name = "Sebastian Neubauer";
   };
   flexw = {
     email = "felix.weilbach@t-online.de";
@@ -2467,11 +2454,11 @@
     email = "fpletz@fnordicwalking.de";
     github = "fpletz";
     githubId = 114159;
-    name = "Franz Pletz";
     keys = [{
-      longkeyid = "rsa4096/0x846FDED7792617B4";
       fingerprint = "8A39 615D CE78 AF08 2E23  F303 846F DED7 7926 17B4";
+      longkeyid = "rsa4096/0x846FDED7792617B4";
     }];
+    name = "Franz Pletz";
   };
   fps = {
     email = "mista.tapas@gmx.net";
@@ -2479,13 +2466,11 @@
     githubId = 84968;
     name = "Florian Paul Schmidt";
   };
-
   fragamus = {
     email = "innovative.engineer@gmail.com";
     github = "fragamus";
     name = "Michael Gough";
   };
-
   fredeb = {
     email = "im@fredeb.dev";
     github = "fredeeb";
@@ -2520,18 +2505,24 @@
     githubId = 1010248;
     name = "Frank Lanitz";
   };
-  fro_ozen = {
-    email = "fro_ozen@gmx.de";
-    github = "froozen";
-    githubId = 1943632;
-    name = "fro_ozen";
-  };
   frontsideair = {
     email = "photonia@gmail.com";
     github = "frontsideair";
     githubId = 868283;
     name = "Fatih Altinok";
   };
+  fro_ozen = {
+    email = "fro_ozen@gmx.de";
+    github = "froozen";
+    githubId = 1943632;
+    name = "fro_ozen";
+  };
+  f--t = {
+    email = "git@f-t.me";
+    github = "f--t";
+    githubId = 2817965;
+    name = "f--t";
+  };
   ftrvxmtrx = {
     email = "ftrvxmtrx@gmail.com";
     github = "ftrvxmtrx";
@@ -2746,18 +2737,18 @@
     github = "gridaphobe";
     name = "Eric Seidel";
   };
-  guibert = {
-    email = "david.guibert@gmail.com";
-    github = "dguibert";
-    githubId = 1178864;
-    name = "David Guibert";
-  };
   groodt = {
     email = "groodt@gmail.com";
     github = "groodt";
     githubId = 343415;
     name = "Greg Roodt";
   };
+  guibert = {
+    email = "david.guibert@gmail.com";
+    github = "dguibert";
+    githubId = 1178864;
+    name = "David Guibert";
+  };
   guibou = {
     email = "guillaum.bouchard@gmail.com";
     github = "guibou";
@@ -2799,7 +2790,7 @@
     github = "hansjoergschurr";
     githubId = 9850776;
     name = "Hans-Jörg Schurr";
-    };
+  };
   HaoZeke = {
     email = "r95g10@gmail.com";
     github = "haozeke";
@@ -2889,12 +2880,12 @@
   };
   hkjn = {
     email = "me@hkjn.me";
-    name = "Henrik Jonsson";
     github = "hkjn";
     keys = [{
-      longkeyid = "rsa4096/0x03EFBF839A5FDC15";
       fingerprint = "D618 7A03 A40A 3D56 62F5  4B46 03EF BF83 9A5F DC15";
+      longkeyid = "rsa4096/0x03EFBF839A5FDC15";
     }];
+    name = "Henrik Jonsson";
   };
   hlolli = {
     email = "hlolli@gmail.com";
@@ -2902,12 +2893,6 @@
     githubId = 6074754;
     name = "Hlodver Sigurdsson";
   };
-  hugoreeves = {
-    email = "hugolreeves@gmail.com";
-    github = "hugoreeves";
-    githubId = 20039091;
-    name = "Hugo Reeves";
-  };
   hodapp = {
     email = "hodapp87@gmail.com";
     github = "Hodapp87";
@@ -2932,6 +2917,12 @@
     githubId = 39689;
     name = "Hugo Tavares Reis";
   };
+  hugoreeves = {
+    email = "hugolreeves@gmail.com";
+    github = "hugoreeves";
+    githubId = 20039091;
+    name = "Hugo Reeves";
+  };
   hyphon81 = {
     email = "zero812n@gmail.com";
     github = "hyphon81";
@@ -3026,11 +3017,11 @@
     email = "contact@infinisil.com";
     github = "infinisil";
     githubId = 20525370;
-    name = "Silvan Mosberger";
     keys = [{
-      longkeyid = "rsa4096/0x422E9EDAE0157170";
       fingerprint = "6C2B 55D4 4E04 8266 6B7D  DA1A 422E 9EDA E015 7170";
+      longkeyid = "rsa4096/0x422E9EDAE0157170";
     }];
+    name = "Silvan Mosberger";
   };
   ingenieroariel = {
     email = "ariel@nunez.co";
@@ -3049,9 +3040,19 @@
     github = "isgy";
     githubId = 13622947;
     keys = [{
-      longkeyid = "rsa4096/0xD3E1B013B4631293";
       fingerprint = "1412 816B A9FA F62F D051 1975 D3E1 B013 B463 1293";
+      longkeyid = "rsa4096/0xD3E1B013B4631293";
+    }];
+  };
+  ivanbrennan = {
+    email = "ivan.brennan@gmail.com";
+    github = "ivanbrennan";
+    githubId = 1672874;
+    keys = [{
+      fingerprint = "7311 2700 AB4F 4CDF C68C  F6A5 79C3 C47D C652 EA54";
+      longkeyid = "rsa4096/0x79C3C47DC652EA54";
     }];
+    name = "Ivan Brennan";
   };
   ivan = {
     email = "ivan@ludios.org";
@@ -3063,25 +3064,15 @@
     email = "tkatchev@gmail.com";
     name = "Ivan Tkatchev";
   };
-  ivanbrennan = {
-    email = "ivan.brennan@gmail.com";
-    github = "ivanbrennan";
-    githubId = 1672874;
-    name = "Ivan Brennan";
-    keys = [{
-      longkeyid = "rsa4096/0x79C3C47DC652EA54";
-      fingerprint = "7311 2700 AB4F 4CDF C68C  F6A5 79C3 C47D C652 EA54";
-    }];
-  };
   ivegotasthma = {
     email = "ivegotasthma@protonmail.com";
     github = "ivegotasthma";
     githubId = 2437675;
-    name = "John Doe";
     keys = [{
-      longkeyid = "rsa4096/09AC52AEA87817A4";
       fingerprint = "4008 2A5B 56A4 79B9 83CB  95FD 09AC 52AE A878 17A4";
+      longkeyid = "rsa4096/09AC52AEA87817A4";
     }];
+    name = "John Doe";
   };
   ixmatus = {
     email = "parnell@digitalmentat.com";
@@ -3101,28 +3092,17 @@
     githubId = 26877687;
     name = "Yurii Izorkin";
   };
-  jacg = {
-    name = "Jacek Generowicz";
-    email = "jacg@my-post-office.net";
-    github = "jacg";
-    githubId = 2570854;
-  };
-  jasoncarr = {
-    email = "jcarr250@gmail.com";
-    github = "jasoncarr0";
-    name = "Jason Carr";
-  };
-  j-keck = {
-    email = "jhyphenkeck@gmail.com";
-    github = "j-keck";
-    githubId = 3081095;
-    name = "Jürgen Keck";
-  };
   j03 = {
     email = "github@johannesloetzsch.de";
     github = "johannesloetzsch";
     name = "Johannes Lötzsch";
   };
+  jacg = {
+    email = "jacg@my-post-office.net";
+    github = "jacg";
+    githubId = 2570854;
+    name = "Jacek Generowicz";
+  };
   jagajaga = {
     email = "ars.seroka@gmail.com";
     github = "jagajaga";
@@ -3159,6 +3139,11 @@
     githubId = 2588851;
     name = "Jan Solanti";
   };
+  jasoncarr = {
+    email = "jcarr250@gmail.com";
+    github = "jasoncarr0";
+    name = "Jason Carr";
+  };
   javaguirre = {
     email = "contacto@javaguirre.net";
     github = "javaguirre";
@@ -3210,8 +3195,8 @@
     github = "jdanekrh";
     githubId = 17877663;
     keys = [{
-      longkeyid = "ed25519/0x69275CADF15D872E";
       fingerprint = "D4A6 F051 AD58 2E7C BCED  5439 6927 5CAD F15D 872E";
+      longkeyid = "ed25519/0x69275CADF15D872E";
     }];
     name = "Jiri Daněk";
   };
@@ -3314,6 +3299,12 @@
     github = "jitwit";
     name = "jitwit";
   };
+  j-keck = {
+    email = "jhyphenkeck@gmail.com";
+    github = "j-keck";
+    githubId = 3081095;
+    name = "Jürgen Keck";
+  };
   jlesquembre = {
     email = "jl@lafuente.me";
     github = "jlesquembre";
@@ -3373,8 +3364,8 @@
   };
   joepie91 = {
     email = "admin@cryto.net";
-    name = "Sven Slootweg";
     github = "joepie91";
+    name = "Sven Slootweg";
   };
   joesalisbury = {
     email = "salisbury.joseph@gmail.com";
@@ -3419,23 +3410,22 @@
     name = "John Ramsden";
   };
   jojosch = {
-    name = "Johannes Schleifenbaum";
     email = "johannes@js-webcoding.de";
     github = "jojosch";
     githubId = 327488;
     keys = [{
-      longkeyid = "ed25519/059093B1A278BCD0";
       fingerprint = "7249 70E6 A661 D84E 8B47  678A 0590 93B1 A278 BCD0";
+      longkeyid = "ed25519/059093B1A278BCD0";
     }];
+    name = "Johannes Schleifenbaum";
   };
   joko = {
     email = "ioannis.koutras@gmail.com";
     github = "jokogr";
     githubId = 1252547;
     keys = [{
-      # compare with https://keybase.io/joko
-      longkeyid = "rsa2048/0x85EAE7D9DF56C5CA";
       fingerprint = "B154 A8F9 0610 DB45 0CA8  CF39 85EA E7D9 DF56 C5CA";
+      longkeyid = "rsa2048/0x85EAE7D9DF56C5CA";
     }];
     name = "Ioannis Koutras";
   };
@@ -3475,10 +3465,10 @@
     name = "Joris Engbers";
   };
   jorsn = {
-    name = "Johannes Rosenberger";
     email = "johannes@jorsn.eu";
     github = "jorsn";
     githubId = 4646725;
+    name = "Johannes Rosenberger";
   };
   jpdoyle = {
     email = "joethedoyle@gmail.com";
@@ -3585,14 +3575,14 @@
     name = "Wael Nasreddine";
   };
   kamadorueda = {
-    name = "Kevin Amado";
     email = "kamadorueda@gmail.com";
     github = "kamadorueda";
     githubId = 47480384;
     keys = [{
-      longkeyid = "rsa4096/0x04D0CEAF916A9A40";
       fingerprint = "2BE3 BAFD 793E A349 ED1F  F00F 04D0 CEAF 916A 9A40";
+      longkeyid = "rsa4096/0x04D0CEAF916A9A40";
     }];
+    name = "Kevin Amado";
   };
   kamilchm = {
     email = "kamil.chm@gmail.com";
@@ -3605,6 +3595,16 @@
     github = "kampfschlaefer";
     name = "Arnold Krille";
   };
+  kampka = {
+    email = "christian@kampka.net";
+    github = "kampka";
+    githubId = 422412;
+    keys = [{
+      fingerprint = "F7FA 0BD0 8775 337C F6AB  4A14 1CBE 9645 DD68 E915";
+      longkeyid = "ed25519/0x1CBE9645DD68E915";
+    }];
+    name = "Christian Kampka";
+  };
   karolchmist = {
     email = "info+nix@chmist.com";
     name = "karolchmist";
@@ -3709,11 +3709,11 @@
     email = "envy1988@gmail.com";
     github = "Kiwi";
     githubId = 35715;
-    name = "Robert Djubek";
     keys = [{
-      longkeyid = "rsa4096/0x156C88A5B0A04B2A";
       fingerprint = "8992 44FC D291 5CA2 0A97  802C 156C 88A5 B0A0 4B2A";
+      longkeyid = "rsa4096/0x156C88A5B0A04B2A";
     }];
+    name = "Robert Djubek";
   };
   kjuvi = {
     email = "quentin.vaucher@pm.me";
@@ -3727,33 +3727,32 @@
   };
   klntsky = {
     email = "klntsky@gmail.com";
-    name = "Vladimir Kalnitsky";
     github = "klntsky";
     githubId = 18447310;
+    name = "Vladimir Kalnitsky";
   };
   kmcopper = {
     email = "kmcopper@danwin1210.me";
-    name = "Kyle Copperfield";
     github = "kmcopper";
     githubId = 57132115;
+    name = "Kyle Copperfield";
   };
   kmeakin = {
     email = "karlwfmeakin@gmail.com";
-    name = "Karl Meakin";
     github = "Kmeakin";
     githubId = 19665139;
+    name = "Karl Meakin";
   };
-
   kmein = {
     email = "kieran.meinhardt@gmail.com";
-    name = "Kierán Meinhardt";
     github = "kmein";
     githubId = 10352507;
+    name = "Kierán Meinhardt";
   };
   knairda = {
     email = "adrian@kummerlaender.eu";
-    name = "Adrian Kummerlaender";
     github = "KnairdA";
+    name = "Adrian Kummerlaender";
   };
   knedlsepp = {
     email = "josef.kemetmueller@gmail.com";
@@ -3808,18 +3807,18 @@
     githubId = 4032;
     name = "Kristoffer Thømt Ravneberg";
   };
-  kroell = {
-    email = "nixosmainter@makroell.de";
-    github = "rokk4";
-    githubId = 17659803;
-    name = "Matthias Axel Kröll";
-  };
   kristoff3r = {
     email = "k.soeholm@gmail.com";
     github = "kristoff3r";
     githubId = 160317;
     name = "Kristoffer Søholm";
   };
+  kroell = {
+    email = "nixosmainter@makroell.de";
+    github = "rokk4";
+    githubId = 17659803;
+    name = "Matthias Axel Kröll";
+  };
   ktf = {
     email = "giulio.eulisse@cern.ch";
     github = "ktf";
@@ -3845,16 +3844,14 @@
     name = "Roman Kuznetsov";
   };
   kylesferrazza = {
-    name = "Kyle Sferrazza";
     email = "kyle.sferrazza@gmail.com";
-
     github = "kylesferrazza";
     githubId = 6677292;
-
     keys = [{
-      longkeyid = "rsa4096/81A1540948162372";
       fingerprint = "5A9A 1C9B 2369 8049 3B48  CF5B 81A1 5409 4816 2372";
+      longkeyid = "rsa4096/81A1540948162372";
     }];
+    name = "Kyle Sferrazza";
   };
   kylewlacy = {
     email = "kylelacy+nix@pm.me";
@@ -3867,18 +3864,18 @@
     github = "laikq";
     name = "Gwendolyn Quasebarth";
   };
-  lasandell = {
-    email = "lasandell@gmail.com";
-    github = "lasandell";
-    githubId = 2034420;
-    name = "Luke Sandell";
-  };
   lambda-11235 = {
     email = "taranlynn0@gmail.com";
     github = "lambda-11235";
     githubId = 16354815;
     name = "Taran Lynn";
   };
+  lasandell = {
+    email = "lasandell@gmail.com";
+    github = "lasandell";
+    githubId = 2034420;
+    name = "Luke Sandell";
+  };
   lassulus = {
     email = "lassulus@gmail.com";
     github = "Lassulus";
@@ -3886,15 +3883,6 @@
   };
   lattfein = {
     email = "lattfein@gmail.com";
-    # Their GitHub account was deleted.
-    #
-    # See: https://github.com/NixOS/nixpkgs/pull/69007 where this
-    # was added but is now owned by a ghost.
-    #
-    # Possibly the username lattfein (currently github ID 56827487) is
-    # owned by the same person, but we should confirm before adding
-    # the GitHub name or ID back.
-    # github = "lattfein";
     name = "Koki Yasuno";
   };
   layus = {
@@ -4051,27 +4039,21 @@
     githubId = 725613;
     name = "Linus Arver";
   };
+  lionello = {
+    email = "lio@lunesu.com";
+    github = "lionello";
+    githubId = 591860;
+    name = "Lionello Lunesu";
+  };
   livnev = {
     email = "lev@liv.nev.org.uk";
     github = "livnev";
     githubId = 3964494;
-    name = "Lev Livnev";
     keys = [{
-      longkeyid = "rsa2048/0x68FF81E6A7850F49";
       fingerprint = "74F5 E5CC 19D3 B5CB 608F  6124 68FF 81E6 A785 0F49";
+      longkeyid = "rsa2048/0x68FF81E6A7850F49";
     }];
-  };
-  luis = {
-      email = "luis.nixos@gmail.com";
-      github = "Luis-Hebendanz";
-      githubId = 22085373;
-      name = "Luis Hebendanz";
-  };
-  lionello = {
-    email = "lio@lunesu.com";
-    github = "lionello";
-    githubId = 591860;
-    name = "Lionello Lunesu";
+    name = "Lev Livnev";
   };
   lluchs = {
     email = "lukas.werling@gmail.com";
@@ -4118,17 +4100,17 @@
     email = "meurerbernardo@gmail.com";
     github = "lovesegfault";
     githubId = 7243783;
-    name = "Bernardo Meurer";
     keys = [
       {
-        longkeyid = "rsa2048/0xE421C74191EA186C";
         fingerprint = "5894 12CE 19DF 582A E10A  3320 E421 C741 91EA 186C";
+        longkeyid = "rsa2048/0xE421C74191EA186C";
       }
       {
-        longkeyid = "rsa2048/0x4A6D87A0E7475769";
         fingerprint = "56A8 E164 E834 290C 4AC0  EE3E 4A6D 87A0 E747 5769";
+        longkeyid = "rsa2048/0x4A6D87A0E7475769";
       }
     ];
+    name = "Bernardo Meurer";
   };
   lowfatcomputing = {
     email = "andreas.wagner@lowfatcomputing.org";
@@ -4177,6 +4159,12 @@
     githubId = 1784379;
     name = "Kyohei Kadota";
   };
+  luis = {
+    email = "luis.nixos@gmail.com";
+    github = "Luis-Hebendanz";
+    githubId = 22085373;
+    name = "Luis Hebendanz";
+  };
   luispedro = {
     email = "luis@luispedro.org";
     github = "luispedro";
@@ -4256,6 +4244,12 @@
     githubId = 1140462;
     name = "magenbluten";
   };
+  maggesi = {
+    email = "marco.maggesi@gmail.com";
+    github = "maggesi";
+    githubId = 1809783;
+    name = "Marco Maggesi";
+  };
   magnetophon = {
     email = "bart@magnetophon.nl";
     github = "magnetophon";
@@ -4286,24 +4280,30 @@
     githubId = 3507;
     name = "Michael Fellinger";
   };
+  marcus7070 = {
+    email = "marcus@geosol.com.au";
+    github = "marcus7070";
+    githubId = 50230945;
+    name = "Marcus Boyd";
+  };
   marcweber = {
     email = "marco-oweber@gmx.de";
     github = "marcweber";
     githubId = 34086;
     name = "Marc Weber";
   };
-  marcus7070 = {
-    email = "marcus@geosol.com.au";
-    github = "marcus7070";
-    githubId = 50230945;
-    name = "Marcus Boyd";
+  marenz = {
+    email = "marenz@arkom.men";
+    github = "marenz2569";
+    githubId = 12773269;
+    name = "Markus Schmidl";
+  };
+  marius851000 = {
+    email = "mariusdavid@laposte.net";
+    github = "marius851000";
+    githubId = 22586596;
+    name = "Marius David";
   };
-	marenz = {
-		email = "marenz@arkom.men";
-		github = "marenz2569";
-		githubId = 12773269;
-		name = "Markus Schmidl";
-	};
   markus1189 = {
     email = "markus1189@gmail.com";
     github = "markus1189";
@@ -4320,12 +4320,6 @@
     email = "markus@wotringer.de";
     name = "Markus Wotringer";
   };
-  marius851000 = {
-    email = "mariusdavid@laposte.net";
-    name = "Marius David";
-    github = "marius851000";
-    githubId = 22586596;
-  };
   marsam = {
     email = "marsam@users.noreply.github.com";
     github = "marsam";
@@ -4348,11 +4342,11 @@
     email = "nixos@gaisseml.de";
     github = "marzipankaiser";
     githubId = 2551444;
-    name = "Marcial Gaißert";
     keys = [{
-      longkeyid = "rsa2048/0xB629036BE399EEE9";
       fingerprint = "B573 5118 0375 A872 FBBF  7770 B629 036B E399 EEE9";
+      longkeyid = "rsa2048/0xB629036BE399EEE9";
     }];
+    name = "Marcial Gaißert";
   };
   matejc = {
     email = "cotman.matej@gmail.com";
@@ -4496,26 +4490,32 @@
     githubId = 365721;
     name = "Francois Truphemus";
   };
-  melsigl = {
-    email = "melanie.bianca.sigl@gmail.com";
-    github = "melsigl";
-    name = "Melanie B. Sigl";
-  };
   melkor333 = {
     email = "samuel@ton-kunst.ch";
     github = "melkor333";
     githubId = 6412377;
     name = "Samuel Ruprecht";
   };
+  melling = {
+    email = "mattmelling@fastmail.com";
+    github = "mattmelling";
+    githubId = 1215331;
+    name = "Matt Melling";
+  };
+  melsigl = {
+    email = "melanie.bianca.sigl@gmail.com";
+    github = "melsigl";
+    name = "Melanie B. Sigl";
+  };
   metabar = {
     email = "softs@metabarcoding.org";
     name = "Celine Mercier";
   };
   metadark = {
     email = "kira.bruneau@gmail.com";
-    name = "Kira Bruneau";
     github = "metadark";
     githubId = 382041;
+    name = "Kira Bruneau";
   };
   mfossen = {
     email = "msfossen@gmail.com";
@@ -4547,7 +4547,7 @@
     githubId = 668926;
     name = "Maximilian Güntner";
   };
-   mhaselsteiner = {
+  mhaselsteiner = {
     email = "magdalena.haselsteiner@gmx.at";
     github = "mhaselsteiner";
     githubId = 20536514;
@@ -4557,12 +4557,11 @@
     email = "joerg@thalheim.io";
     github = "mic92";
     githubId = 96200;
-    name = "Jörg Thalheim";
     keys = [{
-      # compare with https://keybase.io/Mic92
-      longkeyid = "rsa4096/0x003F2096411B5F92";
       fingerprint = "3DEE 1C55 6E1C 3DC5 54F5  875A 003F 2096 411B 5F92";
+      longkeyid = "rsa4096/0x003F2096411B5F92";
     }];
+    name = "Jörg Thalheim";
   };
   michaelpj = {
     email = "michaelpj@gmail.com";
@@ -4642,6 +4641,12 @@
     githubId = 1776903;
     name = "Andrew Abbott";
   };
+  misuzu = {
+    email = "bakalolka@gmail.com";
+    github = "misuzu";
+    githubId = 248143;
+    name = "misuzu";
+  };
   mjanczyk = {
     email = "m@dragonvr.pl";
     github = "mjanczyk";
@@ -4669,27 +4674,33 @@
   mkf = {
     email = "m@mikf.pl";
     github = "mkf";
-    name = "Michał Krzysztof Feiler";
     keys = [{
-      longkeyid = "rsa4096/0xE35C2D7C2C6AC724";
       fingerprint = "1E36 9940 CC7E 01C4 CFE8  F20A E35C 2D7C 2C6A C724";
+      longkeyid = "rsa4096/0xE35C2D7C2C6AC724";
     }];
-  };
-  mkg = {
-    email = "mkg@vt.edu";
-    github = "mkgvt";
-    githubId = 22477669;
-    name = "Mark K Gardner";
+    name = "Michał Krzysztof Feiler";
   };
   mkg20001 = {
     email = "mkg20001+nix@gmail.com";
     github = "mkg20001";
     githubId = 7735145;
-    name = "Maciej Krüger";
     keys = [{
-      longkeyid = "rsa4096/0x0D948CE19CF49C5F";
       fingerprint = "E90C BA34 55B3 6236 740C  038F 0D94 8CE1 9CF4 9C5F";
+      longkeyid = "rsa4096/0x0D948CE19CF49C5F";
     }];
+    name = "Maciej Krüger";
+  };
+  mkg = {
+    email = "mkg@vt.edu";
+    github = "mkgvt";
+    githubId = 22477669;
+    name = "Mark K Gardner";
+  };
+  mlatus = {
+    email = "wqseleven@gmail.com";
+    github = "Ninlives";
+    githubId = 17873203;
+    name = "mlatus";
   };
   mlieberman85 = {
     email = "mlieberman85@gmail.com";
@@ -4711,8 +4722,8 @@
   };
   mmilata = {
     email = "martin@martinmilata.cz";
-    github = "mmilata";
     gitHubId = 85857;
+    github = "mmilata";
     name = "Martin Milata";
   };
   mmlb = {
@@ -4771,11 +4782,11 @@
     email = "code@apb.name";
     github = "moredread";
     githubId = 100848;
-    name = "André-Patrick Bubel";
     keys = [{
-      longkeyid = "rsa8192/0x118CE7C424B45728";
       fingerprint = "4412 38AD CAD3 228D 876C  5455 118C E7C4 24B4 5728";
+      longkeyid = "rsa8192/0x118CE7C424B45728";
     }];
+    name = "André-Patrick Bubel";
   };
   moretea = {
     email = "maarten@moretea.nl";
@@ -4829,12 +4840,6 @@
     githubId = 2881922;
     name = "Francis St-Amour";
   };
-  mtrsk = {
-    email = "marcos.schonfinkel@protonmail.com";
-    github = "mtrsk";
-    githubId = 16356569;
-    name = "Marcos Benevides";
-  };
   mredaelli = {
     email = "massimo@typish.io";
     github = "mredaelli";
@@ -4873,10 +4878,10 @@
     name = "Mikkel Christiansen";
   };
   mschuwalow = {
+    email = "maxim.schuwalow@gmail.com";
     github = "mschuwalow";
     githubId = 16665913;
     name = "Maxim Schuwalow";
-    email = "maxim.schuwalow@gmail.com";
   };
   msiedlarek = {
     email = "mikolaj@siedlarek.pl";
@@ -4913,6 +4918,12 @@
     githubId = 39034;
     name = "Max Treskin";
   };
+  mtrsk = {
+    email = "marcos.schonfinkel@protonmail.com";
+    github = "mtrsk";
+    githubId = 16356569;
+    name = "Marcos Benevides";
+  };
   mudri = {
     email = "lamudri@gmail.com";
     github = "laMudri";
@@ -5018,12 +5029,6 @@
     githubId = 1488603;
     name = "François Espinet";
   };
-  nikitavoloboev = {
-    email = "nikita.voloboev@gmail.com";
-    github = "nikitavoloboev";
-    githubId = 6391776;
-    name = "Nikita Voloboev";
-  };
   nfjinjing = {
     email = "nfjinjing@gmail.com";
     name = "Jinjing Wang";
@@ -5058,6 +5063,12 @@
     githubId = 8214542;
     name = "Nicolò Balzarotti";
   };
+  nikitavoloboev = {
+    email = "nikita.voloboev@gmail.com";
+    github = "nikitavoloboev";
+    githubId = 6391776;
+    name = "Nikita Voloboev";
+  };
   NikolaMandic = {
     email = "nikola@mandic.email";
     github = "NikolaMandic";
@@ -5290,11 +5301,11 @@
     email = "oxij@oxij.org";
     github = "oxij";
     githubId = 391919;
-    name = "Jan Malakhovski";
     keys = [{
-      longkeyid = "rsa2048/0x0E6CA66E5C557AA8";
       fingerprint = "514B B966 B46E 3565 0508  86E8 0E6C A66E 5C55 7AA8";
+      longkeyid = "rsa2048/0x0E6CA66E5C557AA8";
     }];
+    name = "Jan Malakhovski";
   };
   oyren = {
     email = "m.scheuren@oyra.eu";
@@ -5491,11 +5502,11 @@
     email = "nixos@pingiun.com";
     github = "pingiun";
     githubId = 1576660;
-    name = "Jelle Besseling";
     keys = [{
-      longkeyid = "rsa4096/0x9712452E8BE3372E";
       fingerprint = "A3A3 65AE 16ED A7A0 C29C  88F1 9712 452E 8BE3 372E";
+      longkeyid = "rsa4096/0x9712452E8BE3372E";
     }];
+    name = "Jelle Besseling";
   };
   piotr = {
     email = "ppietrasa@gmail.com";
@@ -5592,12 +5603,11 @@
     email = "me@pradyuman.co";
     github = "pradyuman";
     githubId = 9904569;
+    keys = [{
+      fingerprint = "240B 57DE 4271 2480 7CE3  EAC8 4F74 D536 1C4C A31E";
+      longkeyid = "rsa4096/4F74D5361C4CA31E";
+    }];
     name = "Pradyuman Vig";
-    keys = [
-      { longkeyid = "rsa4096/4F74D5361C4CA31E";
-        fingerprint = "240B 57DE 4271 2480 7CE3  EAC8 4F74 D536 1C4C A31E";
-      }
-    ];
   };
   prikhi = {
     email = "pavan.rikhi@gmail.com";
@@ -5609,15 +5619,17 @@
     email = "dev.primeos@gmail.com";
     github = "primeos";
     githubId = 7537109;
-    name = "Michael Weiss";
     keys = [
-      { longkeyid = "ed25519/0x130826A6C2A389FD"; # Git only
+      {
         fingerprint = "86A7 4A55 07D0 58D1 322E  37FD 1308 26A6 C2A3 89FD";
+        longkeyid = "ed25519/0x130826A6C2A389FD";
       }
-      { longkeyid = "rsa3072/0xBCA9943DD1DF4C04"; # Email, etc.
+      {
         fingerprint = "AF85 991C C950 49A2 4205  1933 BCA9 943D D1DF 4C04";
+        longkeyid = "rsa3072/0xBCA9943DD1DF4C04";
       }
     ];
+    name = "Michael Weiss";
   };
   Profpatsch = {
     email = "mail@profpatsch.de";
@@ -5641,11 +5653,11 @@
     email = "pavol@rusnak.io";
     github = "prusnak";
     githubId = 42201;
-    name = "Pavol Rusnak";
     keys = [{
-      longkeyid = "rsa4096/0x91F3B339B9A02A3D";
       fingerprint = "86E6 792F C27B FD47 8860  C110 91F3 B339 B9A0 2A3D";
+      longkeyid = "rsa4096/0x91F3B339B9A02A3D";
     }];
+    name = "Pavol Rusnak";
   };
   pshendry = {
     email = "paul@pshendry.com";
@@ -5731,29 +5743,29 @@
     email = "hi@alyssa.is";
     github = "alyssais";
     githubId = 2768870;
-    name = "Alyssa Ross";
     keys = [{
-      longkeyid = "rsa4096/736CCDF9EF51BD97";
       fingerprint = "7573 56D7 79BB B888 773E  415E 736C CDF9 EF51 BD97";
+      longkeyid = "rsa4096/736CCDF9EF51BD97";
     }];
+    name = "Alyssa Ross";
   };
   rafaelgg = {
     email = "rafael.garcia.gallego@gmail.com";
     github = "rafaelgg";
     name = "Rafael García";
   };
-  raquelgb = {
-    email = "raquel.garcia.bautista@gmail.com";
-    github = "raquelgb";
-    githubId = 1246959;
-    name = "Raquel García";
-  };
   ragge = {
     email = "r.dahlen@gmail.com";
     github = "ragnard";
     githubId = 882;
     name = "Ragnar Dahlen";
   };
+  rakesh4g = {
+    email = "rakeshgupta4u@gmail.com";
+    github = "rakesh4g";
+    githubId = 50867187;
+    name = "Rakesh Gupta";
+  };
   ralith = {
     email = "ben.e.saunders@gmail.com";
     github = "ralith";
@@ -5766,6 +5778,12 @@
     githubId = 14829269;
     name = "Ram Kromberg";
   };
+  raquelgb = {
+    email = "raquel.garcia.bautista@gmail.com";
+    github = "raquelgb";
+    githubId = 1246959;
+    name = "Raquel García";
+  };
   rardiol = {
     email = "ricardo.ardissone@gmail.com";
     github = "rardiol";
@@ -5959,18 +5977,11 @@
     email = "rnhmjoj@inventati.org";
     github = "rnhmjoj";
     githubId = 2817565;
+    keys = [{
+      fingerprint = "92B2 904F D293 C94D C4C9  3E6B BFBA F4C9 75F7 6450";
+      longkeyid = "ed25519/0xBFBAF4C975F76450";
+    }];
     name = "Michele Guerini Rocco";
-    keys =
-    [
-      { longkeyid   = "ed25519/0xBFBAF4C975F76450";
-        fingerprint = "92B2 904F D293 C94D C4C9  3E6B BFBA F4C9 75F7 6450";
-      }
-    ];
-  };
-  rob = {
-    email = "rob.vermaas@gmail.com";
-    github = "rbvermaa";
-    name = "Rob Vermaas";
   };
   robberer = {
     email = "robberer@freakmail.de";
@@ -5983,6 +5994,11 @@
     githubId = 12312980;
     name = "Robbin C.";
   };
+  rob = {
+    email = "rob.vermaas@gmail.com";
+    github = "rbvermaa";
+    name = "Rob Vermaas";
+  };
   roberth = {
     email = "nixpkgs@roberthensing.nl";
     github = "roberth";
@@ -6079,18 +6095,18 @@
     githubId = 506953;
     name = "Ruud van Asseldonk";
   };
-  rvl = {
-    email = "dev+nix@rodney.id.au";
-    github = "rvl";
-    githubId = 1019641;
-    name = "Rodney Lorrimar";
-  };
   rvlander = {
     email = "rvlander@gaetanandre.eu";
     github = "rvlander";
     githubId = 5236428;
     name = "Gaëtan André";
   };
+  rvl = {
+    email = "dev+nix@rodney.id.au";
+    github = "rvl";
+    githubId = 1019641;
+    name = "Rodney Lorrimar";
+  };
   rvolosatovs = {
     email = "rvolosatovs@riseup.net";
     github = "rvolosatovs";
@@ -6129,11 +6145,11 @@
     email = "robert@rycee.net";
     github = "rycee";
     githubId = 798147;
-    name = "Robert Helgesson";
     keys = [{
-      longkeyid = "rsa4096/0x3573356C25C424D4";
       fingerprint = "36CA CF52 D098 CC0E 78FB  0CB1 3573 356C 25C4 24D4";
+      longkeyid = "rsa4096/0x3573356C25C424D4";
     }];
+    name = "Robert Helgesson";
   };
   ryneeverett = {
     email = "ryneeverett@gmail.com";
@@ -6154,10 +6170,10 @@
     name = "Sam Parkinson";
   };
   samrose = {
-   email = "samuel.rose@gmail.com";
-   github = "samrose";
-   githubId = 115821;
-   name = "Sam Rose";
+    email = "samuel.rose@gmail.com";
+    github = "samrose";
+    githubId = 115821;
+    name = "Sam Rose";
   };
   samueldr = {
     email = "samuel@dionne-riel.com";
@@ -6312,11 +6328,11 @@
     email = "servalcat@pm.me";
     github = "servalcatty";
     githubid = 51969817;
-    name = "Serval";
     keys = [{
-      longkeyid = "rsa4096/0x4A2AAAA382F8294C";
       fingerprint = "A317 37B3 693C 921B 480C  C629 4A2A AAA3 82F8 294C";
+      longkeyid = "rsa4096/0x4A2AAAA382F8294C";
     }];
+    name = "Serval";
   };
   sfrijters = {
     email = "sfrijters@gmail.com";
@@ -6427,11 +6443,11 @@
     email = "sikmir@gmail.com";
     github = "sikmir";
     githubId = 688044;
-    name = "Nikolay Korotkiy";
     keys = [{
-      longkeyid = "rsa2048/0xD1DE6D7F693663A5";
       fingerprint = "ADF4 C13D 0E36 1240 BD01  9B51 D1DE 6D7F 6936 63A5";
+      longkeyid = "rsa2048/0xD1DE6D7F693663A5";
     }];
+    name = "Nikolay Korotkiy";
   };
   simonchatts = {
     email = "code@chatts.net";
@@ -6492,21 +6508,21 @@
     email = "setser200018@gmail.com";
     github = "setser";
     githubId = 12733495;
-    name = "Sergey Makarov";
     keys = [{
-      longkeyid = "rsa2048/6AA23A1193B7064B";
       fingerprint = "6F8A 18AE 4101 103F 3C54  24B9 6AA2 3A11 93B7 064B";
+      longkeyid = "rsa2048/6AA23A1193B7064B";
     }];
+    name = "Sergey Makarov";
   };
   smaret = {
     email = "sebastien.maret@icloud.com";
     github = "smaret";
     githubId = 95471;
-    name = "Sébastien Maret";
     keys = [{
-      longkeyid = "rsa4096/0x86E30E5A0F5FC59C";
       fingerprint = "4242 834C D401 86EF 8281  4093 86E3 0E5A 0F5F C59C";
+      longkeyid = "rsa4096/0x86E30E5A0F5FC59C";
     }];
+    name = "Sébastien Maret";
   };
   smironov = {
     email = "grrwlf@gmail.com";
@@ -6514,17 +6530,23 @@
     githubId = 4477729;
     name = "Sergey Mironov";
   };
+  snaar = {
+    email = "snaar@snaar.net";
+    github = "snaar";
+    githubId = 602439;
+    name = "Serguei Narojnyi";
+  };
   sna = {
     email = "abouzahra.9@wright.edu";
     github = "s-na";
     githubId = 20214715;
     name = "S. Nordin Abouzahra";
   };
-  snaar = {
-    email = "snaar@snaar.net";
-    github = "snaar";
-    githubId = 602439;
-    name = "Serguei Narojnyi";
+  snglth = {
+    email = "illia@ishestakov.com";
+    github = "snglth";
+    githubId = 8686360;
+    name = "Illia Shestakov";
   };
   snyh = {
     email = "snyh@snyh.org";
@@ -6548,11 +6570,11 @@
     email = "nilsen.sondre@gmail.com";
     github = "sondr3";
     githubId = 2280539;
-    name = "Sondre Nilsen";
     keys = [{
-      longkeyid = "ed25519/0x25676BCBFFAD76B1";
       fingerprint = "0EC3 FA89 EFBA B421 F82E  40B0 2567 6BCB FFAD 76B1";
+      longkeyid = "ed25519/0x25676BCBFFAD76B1";
     }];
+    name = "Sondre Nilsen";
   };
   sorki = {
     email = "srk@48.io";
@@ -6649,14 +6671,14 @@
     name = "Lukas Epple";
   };
   steshaw = {
-    name = "Steven Shaw";
     email = "steven@steshaw.org";
     github = "steshaw";
     githubId = 45735;
     keys = [{
-      longkeyid = "rsa4096/0x1D9A17DFD23DCB91";
       fingerprint = "0AFE 77F7 474D 1596 EE55  7A29 1D9A 17DF D23D CB91";
+      longkeyid = "rsa4096/0x1D9A17DFD23DCB91";
     }];
+    name = "Steven Shaw";
   };
   stesie = {
     email = "stesie@brokenpipe.de";
@@ -6794,11 +6816,11 @@
     email = "me@tadeo.ca";
     github = "tadeokondrak";
     githubId = 4098453;
-    name = "Tadeo Kondrak";
     keys = [{
-      longkeyid = "ed25519/0xFBE607FCC49516D3";
       fingerprint = "0F2B C0C7 E77C 5B42 AC5B  4C18 FBE6 07FC C495 16D3";
+      longkeyid = "ed25519/0xFBE607FCC49516D3";
     }];
+    name = "Tadeo Kondrak";
   };
   tadfisher = {
     email = "tadfisher@gmail.com";
@@ -6958,36 +6980,36 @@
     githubId = 1141680;
     name = "Thane Gill";
   };
-  the-kenny = {
-    email = "moritz@tarn-vedra.de";
-    github = "the-kenny";
-    name = "Moritz Ulrich";
-  };
   thedavidmeister = {
     email = "thedavidmeister@gmail.com";
     github = "thedavidmeister";
     githubId = 629710;
     name = "David Meister";
   };
+  thefenriswolf = {
+    email = "stefan.rohrbacher97@gmail.com";
+    github = "thefenriswolf";
+    githubId = 8547242;
+    name = "Stefan Rohrbacher";
+  };
   thefloweringash = {
     email = "lorne@cons.org.nz";
     github = "thefloweringash";
     githubId = 42933;
     name = "Andrew Childs";
   };
-  thefenriswolf = {
-    email = "stefan.rohrbacher97@gmail.com";
-    github = "thefenriswolf";
-    githubId = 8547242;
-    name = "Stefan Rohrbacher";
+  the-kenny = {
+    email = "moritz@tarn-vedra.de";
+    github = "the-kenny";
+    name = "Moritz Ulrich";
   };
   thesola10 = {
     email = "thesola10@bobile.fr";
     github = "thesola10";
     githubId = 7287268;
     keys = [{
-      longkeyid = "rsa4096/0x89245619BEBB95BA";
       fingerprint = "1D05 13A6 1AC4 0D8D C6D6  5F2C 8924 5619 BEBB 95BA";
+      longkeyid = "rsa4096/0x89245619BEBB95BA";
     }];
     name = "Karim Vergnes";
   };
@@ -7077,11 +7099,11 @@
     email = "tk@drwx.org";
     github = "tkerber";
     githubId = 5722198;
-    name = "Thomas Kerber";
-    keys = [ {
-      longkeyid = "rsa4096/0x8489B911F9ED617B";
+    keys = [{
       fingerprint = "556A 403F B0A2 D423 F656  3424 8489 B911 F9ED 617B";
-    } ];
+      longkeyid = "rsa4096/0x8489B911F9ED617B";
+    }];
+    name = "Thomas Kerber";
   };
   tmplt = {
     email = "tmplt@dragons.rocks";
@@ -7094,18 +7116,18 @@
     github = "tnias";
     name = "Philipp Bartsch";
   };
-  tobim = {
-    email = "nix@tobim.fastmail.fm";
-    github = "tobim";
-    githubId = 858790;
-    name = "Tobias Mayer";
-  };
   tobiasBora = {
     email = "tobias.bora.list@gmail.com";
     github = "tobiasBora";
     githubId = 2164118;
     name = "Tobias Bora";
   };
+  tobim = {
+    email = "nix@tobim.fastmail.fm";
+    github = "tobim";
+    githubId = 858790;
+    name = "Tobias Mayer";
+  };
   tohl = {
     email = "tom@logand.com";
     github = "tohl";
@@ -7199,6 +7221,12 @@
     githubId = 563054;
     name = "Thomas Tuegel";
   };
+  turbomack = {
+    email = "marek.faj@gmail.com";
+    github = "turboMaCk";
+    githubId = 2130305;
+    name = "Marek Fajkus";
+  };
   tv = {
     email = "tv@krebsco.de";
     github = "4z3";
@@ -7227,14 +7255,14 @@
     name = "James ‘Twey’ Kay";
   };
   twhitehead = {
-    name = "Tyson Whitehead";
     email = "twhitehead@gmail.com";
     github = "twhitehead";
     githubId = 787843;
     keys = [{
-      longkeyid = "rsa2048/0x594258F0389D2802";
       fingerprint = "E631 8869 586F 99B4 F6E6  D785 5942 58F0 389D 2802";
+      longkeyid = "rsa2048/0x594258F0389D2802";
     }];
+    name = "Tyson Whitehead";
   };
   typetetris = {
     email = "ericwolf42@mail.com";
@@ -7354,14 +7382,14 @@
     name = "Vitomir Čanadi";
   };
   vcunat = {
-    name = "Vladimír Čunát";
-    email = "v@cunat.cz"; # vcunat@gmail.com predominated in commits before 2019/03
+    email = "v@cunat.cz";
     github = "vcunat";
     githubId = 1785925;
     keys = [{
-      longkeyid = "rsa4096/0xE747DF1F9575A3AA";
       fingerprint = "B600 6460 B60A 80E7 8206  2449 E747 DF1F 9575 A3AA";
+      longkeyid = "rsa4096/0xE747DF1F9575A3AA";
     }];
+    name = "Vladimír Čunát";
   };
   vdemeester = {
     email = "vincent@sbr.pm";
@@ -7397,11 +7425,11 @@
     email = "vika@fireburn.ru";
     github = "kisik21";
     githubId = 7953163;
-    name = "Vika Shleina";
     keys = [{
-      longkeyid = "rsa4096/0x5402B9B5497BACDB";
       fingerprint = "A03C D09C 36CF D9F6 1ADF  AF11 5402 B9B5 497B ACDB";
+      longkeyid = "rsa4096/0x5402B9B5497BACDB";
     }];
+    name = "Vika Shleina";
   };
   vinymeuh = {
     email = "vinymeuh@gmail.com";
@@ -7494,11 +7522,17 @@
     githubId = 3889405;
     name = "vyp";
   };
+  waiting-for-dev = {
+    email = "marc@lamarciana.com";
+    github = "waiting-for-dev";
+    githubId = 52650;
+    name = "Marc Busqué";
+  };
   waynr = {
-    name = "Wayne Warren";
     email = "wayne.warren.s@gmail.com";
     github = "waynr";
     githubId = 1441126;
+    name = "Wayne Warren";
   };
   wchresta = {
     email = "wchresta.nix@chrummibei.ch";
@@ -7506,6 +7540,12 @@
     githubId = 34962284;
     name = "wchresta";
   };
+  wd15 = {
+    email = "daniel.wheeler2@gmail.com";
+    github = "wd15";
+    githubId = 1986844;
+    name = "Daniel Wheeler";
+  };
   wedens = {
     email = "kirill.wedens@gmail.com";
     name = "wedens";
@@ -7719,6 +7759,16 @@
     githubId = 7040031;
     name = "Yannik Sander";
   };
+  Yumasi = {
+    email = "gpagnoux@gmail.com";
+    github = "Yumasi";
+    githubId = 24368641;
+    keys = [{
+      fingerprint = "85F8 E850 F8F2 F823 F934  535B EC50 6589 9AEA AF4C";
+      longkeyid = "rsa4096/0xEC5065899AEAAF4C";
+    }];
+    name = "Guillaume Pagnoux";
+  };
   yuriaisaka = {
     email = "yuri.aisaka+nix@gmail.com";
     github = "yuriaisaka";
@@ -7731,28 +7781,12 @@
     githubId = 1866448;
     name = "Eric Bailey";
   };
-  Yumasi = {
-    email = "gpagnoux@gmail.com";
-    github = "Yumasi";
-    githubId = 24368641;
-    name = "Guillaume Pagnoux";
-    keys = [{
-      longkeyid = "rsa4096/0xEC5065899AEAAF4C";
-      fingerprint = "85F8 E850 F8F2 F823 F934  535B EC50 6589 9AEA AF4C";
-    }];
-  };
   yvt = {
     email = "i@yvt.jp";
     github = "yvt";
     githubId = 5253988;
     name = "yvt";
   };
-  maggesi = {
-    email = "marco.maggesi@gmail.com";
-    github = "maggesi";
-    githubId = 1809783;
-    name = "Marco Maggesi";
-  };
   zachcoyle = {
     email = "zach.coyle@gmail.com";
     github = "zachcoyle";
@@ -7793,10 +7827,10 @@
     name = "Zef Hemel";
   };
   zfnmxt = {
-    name = "zfnmxt";
     email = "zfnmxt@zfnmxt.com";
     github = "zfnmxt";
     githubId = 37446532;
+    name = "zfnmxt";
   };
   zgrannan = {
     email = "zgrannan@gmail.com";
@@ -7822,6 +7856,12 @@
     githubId = 6067895;
     name = "Al Zohali";
   };
+  zokrezyl = {
+    email = "zokrezyl@gmail.com";
+    github = "zokrezyl";
+    githubId = 51886259;
+    name = "Zokre Zyl";
+  };
   zookatron = {
     email = "tim@zookatron.com";
     github = "zookatron";
@@ -7852,58 +7892,4 @@
     githubId = 32876;
     name = "Diego Zamboni";
   };
-  turbomack = {
-    email = "marek.faj@gmail.com";
-    github = "turboMaCk";
-    githubId = 2130305;
-    name = "Marek Fajkus";
-  };
-  melling = {
-    email = "mattmelling@fastmail.com";
-    github = "mattmelling";
-    githubId = 1215331;
-    name = "Matt Melling";
-  };
-  wd15 = {
-    email = "daniel.wheeler2@gmail.com";
-    github = "wd15";
-    githubId = 1986844;
-    name = "Daniel Wheeler";
-  };
-  misuzu = {
-    email = "bakalolka@gmail.com";
-    github = "misuzu";
-    githubId = 248143;
-    name = "misuzu";
-  };
-  zokrezyl = {
-    email = "zokrezyl@gmail.com";
-    github = "zokrezyl";
-    githubId = 51886259;
-    name = "Zokre Zyl";
-  };
-  rakesh4g = {
-    email = "rakeshgupta4u@gmail.com";
-    github = "rakesh4g";
-    githubId = 50867187;
-    name = "Rakesh Gupta";
-  };
-  mlatus = {
-    email = "wqseleven@gmail.com";
-    github = "Ninlives";
-    githubId = 17873203;
-    name = "mlatus";
-  };
-  waiting-for-dev = {
-    email = "marc@lamarciana.com";
-    github = "waiting-for-dev";
-    githubId = 52650;
-    name = "Marc Busqué";
-  };
-  snglth = {
-    email = "illia@ishestakov.com";
-    github = "snglth";
-    githubId = 8686360;
-    name = "Illia Shestakov";
-  };
 }
