From: "Okina Matara" <okinan@chiru.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/69] nodePackages: meguca: 1.0.7 update
Date: Mon, 02 Jul 2018 21:58:09 +0000
Message-ID: <42887.patch.6f96f5549c11@nixpkgs.nixlore.dev>
In-Reply-To: <42887@nixpkgs.nixlore.dev>
References: <42887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42887/commits/6f96f5549c116ac8dbb27d758bbf92955b7e94d3
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/node-packages-v6.nix        | 1462 ++++++++++++-----
 .../node-packages/node-packages-v8.nix        |  186 ++-
 2 files changed, 1265 insertions(+), 383 deletions(-)

diff --git a/pkgs/development/node-packages/node-packages-v6.nix b/pkgs/development/node-packages/node-packages-v6.nix
index 8aaa7a4d8317..5a229b0da160 100644
--- a/pkgs/development/node-packages/node-packages-v6.nix
+++ b/pkgs/development/node-packages/node-packages-v6.nix
@@ -100,13 +100,18 @@ let
       version = "7.0.4";
       src = fetchurl {
         url = "https://registry.npmjs.org/@types/babel-types/-/babel-types-7.0.4.tgz";
+<<<<<<< HEAD
         sha512 = "WiZhq3SVJHFRgRYLXvpf65XnV6ipVHhnNaNvE8yCimejrGglkg38kEj0JcizqwSHxmPSjcTlig/6JouxLGEhGw==";
+=======
+        sha512 = "0dj2q9cn65jdyhgibjw93fjcg38f15bng42bx28j3y0v4i5d2na6rwahb616vx36mkphm59m1byg5gbbzx5w2qnh58p294mfjmn29js";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "@types/babylon-6.16.3" = {
       name = "_at_types_slash_babylon";
       packageName = "@types/babylon";
       version = "6.16.3";
+<<<<<<< HEAD
       src = fetchurl {
         url = "https://registry.npmjs.org/@types/babylon/-/babylon-6.16.3.tgz";
         sha512 = "lyJ8sW1PbY3uwuvpOBZ9zMYKshMnQpXmeDHh8dj9j2nJm/xrW0FgB5gLSYOArj5X0IfaXnmhFoJnhS4KbqIMug==";
@@ -128,21 +133,23 @@ let
       name = "_at_types_slash_form-data";
       packageName = "@types/form-data";
       version = "2.2.1";
+=======
+>>>>>>> nodePackages: meguca: 1.0.7 update
       src = fetchurl {
-        url = "https://registry.npmjs.org/@types/form-data/-/form-data-2.2.1.tgz";
-        sha512 = "2fv2qaz90rp6ib2s45ix0p3a4bd6yl6k94k1kkhw7w4s2aa5mqc6chppkf6pfvsz1l6phh7y0xswyfyzjgny7qzascch8c7ws20a0r4";
+        url = "https://registry.npmjs.org/@types/babylon/-/babylon-6.16.3.tgz";
+        sha512 = "2x0r8kf18p8arw22shpjpnshz85fgmfh21lj2wq0xh42nvbzjdwjscgzpcg3q9ig3k9ahi72fr0mincglb3isgbqbp8svagdnqpq8lp";
       };
     };
-<<<<<<< HEAD
-    "@types/node-10.3.1" = {
+    "@types/node-10.3.5" = {
       name = "_at_types_slash_node";
       packageName = "@types/node";
-      version = "10.3.1";
+      version = "10.3.5";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@types/node/-/node-10.3.1.tgz";
-        sha512 = "0xqz0wlddb3vi0mmlncn1ypd7sa2zv3fcq58jk7nr0xdsrwwzn9ncdq784lvg8d2k7lzq1p2kjyak5nghq0imbdj8hrmk6365lgvi92";
+        url = "https://registry.npmjs.org/@types/node/-/node-10.3.5.tgz";
+        sha512 = "239crslw8yfvmbk5ibh5sh4fhf97j5kls7qgnacm818j6a067ywdiaab0ridjiqm1f1r5nbdip2i1ryjzfn96h6jyh3pp8qvmj70m7a";
       };
     };
+<<<<<<< HEAD
     "@types/node-8.10.18" = {
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
       name = "_at_types_slash_node";
@@ -390,6 +397,17 @@ let
         url = "https://registry.npmjs.org/@webassemblyjs/wast-printer/-/wast-printer-1.5.10.tgz";
         sha512 = "3qwkz89g5fgn3hwbm7fb4v0zdgq2vr8nb98cg4w0r5za21xry06m8yzwka5j6h9qxz2qqxy019mfxxga03c0g8v8lw5fkf4d4kdk34z";
 =======
+=======
+    "@types/node-8.10.20" = {
+      name = "_at_types_slash_node";
+      packageName = "@types/node";
+      version = "8.10.20";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/@types/node/-/node-8.10.20.tgz";
+        sha512 = "2191b3qs3mj790giz1hdz9nklp2nhvh15gab5yk0la4mb20ir8g0yxdaq7qmp68c8q5s90nnnqkqq8aj85qpqd80fpg14zmj3xprg1k";
+      };
+    };
+>>>>>>> nodePackages: meguca: 1.0.7 update
     "@webassemblyjs/ast-1.5.12" = {
       name = "_at_webassemblyjs_slash_ast";
       packageName = "@webassemblyjs/ast";
@@ -550,8 +568,11 @@ let
       src = fetchurl {
         url = "https://registry.npmjs.org/@webassemblyjs/wast-printer/-/wast-printer-1.5.12.tgz";
         sha512 = "225rq38m20syf9hgmw0mcfx5pgxknjrpw69c99267320cj3byqn07yiqbjagmq4x6yw5c1kp5ylawaqk49bjyjzjzr005i4wx6m2psw";
+<<<<<<< HEAD
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
+=======
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "@zeit/schemas-1.2.0" = {
@@ -758,7 +779,11 @@ let
       version = "5.7.1";
       src = fetchurl {
         url = "https://registry.npmjs.org/acorn/-/acorn-5.7.1.tgz";
+<<<<<<< HEAD
         sha512 = "d+nbxBUGKg7Arpsvbnlq61mc12ek3EY8EQldM3GPAhWJ1UVxC6TDGbIvUMNU6obBX3i1+ptCIzV4vq0gFPEGVQ==";
+=======
+        sha512 = "1ahdw8l42nvwy1m4d19pymmg1gw31paak1m0bxj371s82vi8paqj582ixqk6p8924y4dp54czbrqngbd9wnwbwvmv00wah62p2dpsbp";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "acorn-dynamic-import-3.0.0" = {
@@ -803,7 +828,11 @@ let
       version = "4.1.1";
       src = fetchurl {
         url = "https://registry.npmjs.org/acorn-jsx/-/acorn-jsx-4.1.1.tgz";
+<<<<<<< HEAD
         sha512 = "JY+iV6r+cO21KtntVvFkD+iqjtdpRUpGqKWgfkCdZq1R+kbreEl8EcdcJR4SmiIgsIQT33s6QzheQ9a275Q8xw==";
+=======
+        sha512 = "33kr57gnvb46piq8cx7ppqkhjq208ls28g2ap6725y4jy7b8vx53bb6km07x855m134lib9sy7ams0gckqmdvfr5asysw7ym9bs53r5";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "acorn-node-1.5.2" = {
@@ -812,7 +841,11 @@ let
       version = "1.5.2";
       src = fetchurl {
         url = "https://registry.npmjs.org/acorn-node/-/acorn-node-1.5.2.tgz";
+<<<<<<< HEAD
         sha512 = "krFKvw/d1F17AN3XZbybIUzEY4YEPNiGo05AfP3dBlfVKrMHETKpgjpuZkSF8qDNt9UkQcqj7am8yJLseklCMg==";
+=======
+        sha512 = "0r44jbsxj9cig59xniwlh94snvwv87jhm26cvishalk4487ncmdamq6vpypqh2flf3dhg04hriw8k11kfy6bmyx01xmvm6x1yzlmccj";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "active-x-obfuscator-0.0.1" = {
@@ -1023,8 +1056,6 @@ let
       };
     };
     "ajv-6.5.0" = {
-<<<<<<< HEAD
-=======
       name = "ajv";
       packageName = "ajv";
       version = "6.5.0";
@@ -1043,7 +1074,6 @@ let
       };
     };
     "ajv-6.5.1" = {
->>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
       name = "ajv";
       packageName = "ajv";
       version = "6.5.1";
@@ -1947,6 +1977,7 @@ let
         sha1 = "102c9e9e9005d3e7e3829bf0c4fa24ee862ee9b9";
       };
     };
+<<<<<<< HEAD
     "astral-regex-1.0.0" = {
       name = "astral-regex";
       packageName = "astral-regex";
@@ -1956,6 +1987,8 @@ let
         sha512 = "+Ryf6g3BKoRc7jfp7ad8tM4TtMiaWvbF/1/sQcZPkkS7ag3D5nMBCe2UfOTONtAkaG0tO0ij3C5Lwmf1EiyjHg==";
       };
     };
+=======
+>>>>>>> nodePackages: meguca: 1.0.7 update
     "async-0.1.22" = {
       name = "async";
       packageName = "async";
@@ -2133,7 +2166,11 @@ let
       version = "1.2.1";
       src = fetchurl {
         url = "https://registry.npmjs.org/auto-bind/-/auto-bind-1.2.1.tgz";
+<<<<<<< HEAD
         sha512 = "/W9yj1yKmBLwpexwAujeD9YHwYmRuWFGV8HWE7smQab797VeHa4/cnE2NFeDhA+E+5e/OGBI8763EhLjfZ/MXA==";
+=======
+        sha512 = "1fcr7vxwc915dxyyd460f5zjzxq83w4hdbk8dkif8zsw7aynpvzp9j14sxi7mn1ax363fcii70hgmhgvvl04w7clpq1564abj7p4vzx";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "aws-sdk-1.18.0" = {
@@ -2145,6 +2182,7 @@ let
         sha1 = "00f35b2d27ac91b1f0d3ef2084c98cf1d1f0adc3";
       };
     };
+<<<<<<< HEAD
 <<<<<<< HEAD
     "aws-sdk-2.265.1" = {
 =======
@@ -2171,6 +2209,15 @@ let
         sha512 = "3xii67fvbmza2v2asza89vxqkpqv2lksnf95qxpp4fh881kqrrbvxf2pvdmfv1y1ci7za60jabjsfzfvhyrj4f11k8v454qn8mnp25z";
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
+=======
+    "aws-sdk-2.263.1" = {
+      name = "aws-sdk";
+      packageName = "aws-sdk";
+      version = "2.263.1";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/aws-sdk/-/aws-sdk-2.263.1.tgz";
+        sha512 = "26brcpdb67335ifyh935bslqvq3idyvpix1c61sn0j1lk7alk16k8klwbkbfz5dpfqyyhmzl3b3jg91hp68xwd7c9ghxg88nnkk48zy";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "aws-sign-0.2.0" = {
@@ -2503,7 +2550,11 @@ let
       version = "0.10.7";
       src = fetchurl {
         url = "https://registry.npmjs.org/azure-asm-website/-/azure-asm-website-0.10.7.tgz";
+<<<<<<< HEAD
         sha512 = "h3OmXKKOLd4sbf4khrxqGTjspjqpKduKN9EWgEoIeNhMY+PVKrVEIMr3ZyKzmmy/8123MD+ip67wMqUKSTLtUA==";
+=======
+        sha512 = "18fscj91ajk5w5flyi3yc5pbprvyv4snci6gxya412baanmwdilrn3q115805ni6y5dnad97akfqf0rday8c97ydlndwbcfl9facww7";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "azure-batch-3.2.2" = {
@@ -2512,7 +2563,11 @@ let
       version = "3.2.2";
       src = fetchurl {
         url = "https://registry.npmjs.org/azure-batch/-/azure-batch-3.2.2.tgz";
+<<<<<<< HEAD
         sha512 = "IM5nUITXMgTFTF4avRxsz/oLcMXLSZEzpukulRRpO1emXBI4EgSIr0++hUo+AZ94MINE2C4DXgCDiQ9P0suYXw==";
+=======
+        sha512 = "1grijyj9w7qk0q0bq1jxn24hcq7i7q17r58bgjgmy4084iq29facmrvd4a9abp9lqrr2jfbqmq0pyngdhfbs6jy9k2h8cnphi86gki0";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "azure-common-0.9.20" = {
@@ -2557,7 +2612,11 @@ let
       version = "0.10.6";
       src = fetchurl {
         url = "https://registry.npmjs.org/azure-monitoring/-/azure-monitoring-0.10.6.tgz";
+<<<<<<< HEAD
         sha512 = "6HNA8VuC5qYvQMjcQt2/zlB7oyAJ7n6KGIYGstS6KS9Orux0peqxlrGPDeQRa4jDNq6ili83KiGc7RhWcgsE4Q==";
+=======
+        sha512 = "3hh82vjaqcfv71158vjz5m2mqvc723b27j0v3xijsqym9blxjp4wbr9pbab41l63257xvh942ipnl6fpzfl5p6880psdrl2bgql0wz8";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "azure-servicefabric-0.1.5" = {
@@ -3073,6 +3132,7 @@ let
         sha1 = "159a49b9a9714c1fb102f2e0ed1906fab6a450f4";
       };
     };
+<<<<<<< HEAD
 <<<<<<< HEAD
     "big-integer-1.6.32" = {
 =======
@@ -3090,6 +3150,8 @@ let
         url = "https://registry.npmjs.org/big-integer/-/big-integer-1.6.30.tgz";
         sha512 = "0mpq1fin33p53fjgylmnrc0g51raqmprdpkm51vkl2na7mar5a778mlnwv6wrj98fjcx30wijf0zms9l88ibprn36z39jpw9zpcaq1c";
 =======
+=======
+>>>>>>> nodePackages: meguca: 1.0.7 update
     "big-integer-1.6.31" = {
       name = "big-integer";
       packageName = "big-integer";
@@ -3097,8 +3159,11 @@ let
       src = fetchurl {
         url = "https://registry.npmjs.org/big-integer/-/big-integer-1.6.31.tgz";
         sha512 = "047nkbj5b46cnqrz6rpjcqnzqmrcrk88wc60g74fla91ib7njxbddvm90fv3pfdcwv5pj8jrs7avvvqll6mmjzyijkk5i7hf4sdjdll";
+<<<<<<< HEAD
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
+=======
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "big.js-3.2.0" = {
@@ -3736,7 +3801,11 @@ let
       version = "1.11.3";
       src = fetchurl {
         url = "https://registry.npmjs.org/browser-resolve/-/browser-resolve-1.11.3.tgz";
+<<<<<<< HEAD
         sha512 = "exDi1BYWB/6raKHmDTCicQfTkqwN5fioMFV4j8BsfMU4R2DK/QfZfK7kOVkmWCNANf0snkBzqGqAJBao9gZMdQ==";
+=======
+        sha512 = "1slq1pnm0b2903am1rl17iczlsl08sq4rckkr5fgkchgzfac13kiibwdk08yy2m62lgir8dmj9d61vil8q0vrm1d2mzw1qn2vaf443v";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "browser-stdout-1.3.1" = {
@@ -4478,6 +4547,7 @@ let
       };
     };
 <<<<<<< HEAD
+<<<<<<< HEAD
 =======
 <<<<<<< HEAD
     "caniuse-lite-1.0.30000850" = {
@@ -4489,13 +4559,15 @@ let
         sha512 = "109fg3d4qqzsnn1jmrjih7nhddicpkxsyhq60dhx3s6g2rgcfjas5n56h4xfncqq0j3vrbn3w0x35dhlq2cxh4khsfpq8kz8kqvhwl8";
 =======
     "caniuse-lite-1.0.30000851" = {
+=======
+    "caniuse-lite-1.0.30000856" = {
+>>>>>>> nodePackages: meguca: 1.0.7 update
       name = "caniuse-lite";
       packageName = "caniuse-lite";
-      version = "1.0.30000851";
+      version = "1.0.30000856";
       src = fetchurl {
-        url = "https://registry.npmjs.org/caniuse-lite/-/caniuse-lite-1.0.30000851.tgz";
-        sha512 = "22km2mq3dj2lhwfj1rp4ws5iqb6v5x70fpm19sz8d2j1x6awzi2diwg280w1nvpffv6z9ijgyhyj3q7wxyvgg3qpqs0ixqbaw1rqmv3";
->>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
+        url = "https://registry.npmjs.org/caniuse-lite/-/caniuse-lite-1.0.30000856.tgz";
+        sha512 = "0m12939p8vav2l33cmfxzvxyi8blq88j20p52pc5n9mb2ci558k2gqgdx8gjqppvlx4100khqc85lmafbs1zvm1r6k0fca719q9hyf7";
       };
     };
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
@@ -4829,7 +4901,11 @@ let
       version = "2.0.4";
       src = fetchurl {
         url = "https://registry.npmjs.org/chokidar/-/chokidar-2.0.4.tgz";
+<<<<<<< HEAD
         sha512 = "z9n7yt9rOvIJrMhvDtDictKrkFHeihkNl6uWMmZlmL6tJtX9Cs+87oK+teBx+JIgzvbX3yZHT3eF8vpbDxHJXQ==";
+=======
+        sha512 = "1fwj48gbgxg51bp9x3jdpypyv7214pqf7hbbgl2xsycy2pxslkavglqcmk355mbjw6ik2nya68aplkjwb80wvy8mh4z4fkbvz5gpnfg";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "chownr-0.0.2" = {
@@ -5481,7 +5557,11 @@ let
       version = "1.9.2";
       src = fetchurl {
         url = "https://registry.npmjs.org/color-convert/-/color-convert-1.9.2.tgz";
+<<<<<<< HEAD
         sha512 = "3NUJZdhMhcdPn8vJ9v2UQJoH0qqoGUkYTgFEPZaPjEtwmmKUfNV46zZmgB2M5M4DCEQHMaCfWHCxiBflLm04Tg==";
+=======
+        sha512 = "173hv9fwlbqicbhb2gs0c878h407kp4ihfq0rinxdwdaz4lcad70jwciyb3si019qc4j6d8mb90g6j0jkyzdjfbkx7wg1acv1jhkmfw";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "color-name-1.1.1" = {
@@ -6571,7 +6651,11 @@ let
       version = "2.2.4";
       src = fetchurl {
         url = "https://registry.npmjs.org/cordova-common/-/cordova-common-2.2.4.tgz";
+<<<<<<< HEAD
         sha512 = "tL6cfygm2EUU658Id4ROs/BFETvxFKX1gj8rxoXOWR1xxzPtXfgvjiqmMBsUIbBgIZomsq09Xj48qkU7xHBJ1Q==";
+=======
+        sha512 = "3aljw647d2slg1ybqysvci6k8hn1c112hdk19iaiqpzhpgd6g3p27arrs2wcarzhbssa57i7c8lbw5k9s27f24zxca4bn1651zrrgml";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "cordova-create-1.1.2" = {
@@ -6592,6 +6676,7 @@ let
         sha1 = "4986d0779b36eb239822c2ab413a47ff9f097fea";
       };
     };
+<<<<<<< HEAD
     "cordova-js-4.2.4" = {
       name = "cordova-js";
       packageName = "cordova-js";
@@ -6599,6 +6684,15 @@ let
       src = fetchurl {
         url = "https://registry.npmjs.org/cordova-js/-/cordova-js-4.2.4.tgz";
         sha512 = "Qy0O3w/gwbIqIJzlyCy60nPwJlF1c74ELpsfDIGXB92/uST5nQSSUDVDP4UOfb/c6OU7yPqxhCWOGROyTYKPDw==";
+=======
+    "cordova-js-4.2.3" = {
+      name = "cordova-js";
+      packageName = "cordova-js";
+      version = "4.2.3";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/cordova-js/-/cordova-js-4.2.3.tgz";
+        sha512 = "2f1zm6j1vbhvmpzrmb5k1mg76r9f0dgvx0cdp476w38xg6azlkxr8mvardwkcsz56wdaf84w9cmni23cih09hiwnngjb393zgjmrwgv";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "cordova-lib-8.0.0" = {
@@ -6630,6 +6724,7 @@ let
         sha512 = "3v0v93cf8mhli9ai6lzjx7ch43npl08m18i1yx0kaqql23m0s0yf13vbfy4rch9h7rhyjzacjrjwbbbxizjlflcwrc0k2djjw7payfx";
       };
     };
+<<<<<<< HEAD
     "core-js-1.2.7" = {
       name = "core-js";
       packageName = "core-js";
@@ -6640,6 +6735,8 @@ let
         sha512 = "3Xl1D5eyiQlY5ow6Kn/say0us2TqSw/zgQmyTLxbewTngQZ1CIqxmqD7EFGoCNBrB4HsdPmpiSpFCitybKQN9g==";
       };
     };
+=======
+>>>>>>> nodePackages: meguca: 1.0.7 update
     "core-js-2.5.7" = {
       name = "core-js";
       packageName = "core-js";
@@ -7279,7 +7376,11 @@ let
       version = "3.0.1";
       src = fetchurl {
         url = "https://registry.npmjs.org/dat-dns/-/dat-dns-3.0.1.tgz";
+<<<<<<< HEAD
         sha512 = "OBolbMJNk7Uknw8po7Yv4XGNewH6VbuPQNrcf57EwtvgR8ScNUBDporU+DiCXYh2F7GwOcsCyVkSb++guR+OoA==";
+=======
+        sha512 = "2h8w7xrl3pny4jrr41cnfdhn4bpd22xh8wgim4alr1l0dcwqi3y1ny2qjg7zp6s827vnmgs05xqswg15yva6a8gkwjbb4sdq9n2a6iq";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "dat-doctor-1.4.0" = {
@@ -7333,7 +7434,11 @@ let
       version = "2.2.0";
       src = fetchurl {
         url = "https://registry.npmjs.org/dat-link-resolve/-/dat-link-resolve-2.2.0.tgz";
+<<<<<<< HEAD
         sha512 = "cu6Fwapm34myc5um6jdQBrtDkjx28oVkOVHbaV4YNLdxrRqUm+FlWuIqFk7zaCZDoZg5TMlCG1SF0j3AFbiOYA==";
+=======
+        sha512 = "1h8xf0mq0yx51al3d1cjk1rk2hl69k8yd71cap2b9jy36wl3anp3drl31g6knsi75j8bwkn7j947fq6a0vym9lvffr8kpv6mb0qbvkj";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "dat-log-1.1.1" = {
@@ -8404,7 +8509,11 @@ let
       version = "2.1.0";
       src = fetchurl {
         url = "https://registry.npmjs.org/dom4/-/dom4-2.1.0.tgz";
+<<<<<<< HEAD
         sha512 = "18oT+LfQaOT46/HmdB+t8A3+ROaN/sY/P0C9i0PyasmeuDq+iThh09gpI8rmt2ZA5B6KuHpuW2qURAZMjNs+gg==";
+=======
+        sha512 = "213xnwc9h34953abdp7mf4a3vj40rmpwv526afqsdhki2dy7aw9xjbay91qpga07wzwdzldwr2gw3ghmlgp9rpixgwf8s6hnzw17jnp";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "domain-browser-1.1.7" = {
@@ -8749,6 +8858,18 @@ let
         sha1 = "cc872c168880ae3c7189762fd5ffc00896c9518a";
       };
     };
+<<<<<<< HEAD
+=======
+    "electron-to-chromium-1.3.50" = {
+      name = "electron-to-chromium";
+      packageName = "electron-to-chromium";
+      version = "1.3.50";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/electron-to-chromium/-/electron-to-chromium-1.3.50.tgz";
+        sha1 = "7438b76f92b41b919f3fbdd350fbd0757dacddf7";
+      };
+    };
+>>>>>>> nodePackages: meguca: 1.0.7 update
     "elegant-spinner-1.0.1" = {
       name = "elegant-spinner";
       packageName = "elegant-spinner";
@@ -9107,7 +9228,11 @@ let
       version = "1.3.2";
       src = fetchurl {
         url = "https://registry.npmjs.org/error-ex/-/error-ex-1.3.2.tgz";
+<<<<<<< HEAD
         sha512 = "7dFHNmqeFSEt2ZBsCriorKnn3Z2pj+fd9kmI6QoWw4//DL+icEBfc0U7qJCisqrTsKTjw4fNFy2pW9OqStD84g==";
+=======
+        sha512 = "3igrl2amb9mpa9d2z6qghz3ljqd7amjla8ahfs5fdgl0w52pw6gz3y32q5fk229yvfyg3x9kpfygadcm2w0lv4hv4nj25cyd8v4glgd";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "errorhandler-1.4.3" = {
@@ -9399,7 +9524,11 @@ let
       version = "4.0.0";
       src = fetchurl {
         url = "https://registry.npmjs.org/eslint-scope/-/eslint-scope-4.0.0.tgz";
+<<<<<<< HEAD
         sha512 = "1G6UTDi7Jc1ELFwnR58HV4fK9OQK4S6N985f166xqXxpjU6plxFISJa2Ba9KCQuFa8RCnj/lSFJbHo7UFDBnUA==";
+=======
+        sha512 = "186fc0lsj71wnsj93jkz7j2qimqa2q99aphbdln914135x99s6njz59n6pdfpyfyy6jxq8awkscm1sp0yglf9sw5i2cs9dv71698vnl";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "eslint-visitor-keys-1.0.0" = {
@@ -9429,6 +9558,15 @@ let
         sha512 = "kapdTCt1bjmspxStVKX6huolXVV5ZfyZguY1lcfhVVZstce3bqxH9mcLzNn3/mlgW6wQ732+0fuG9v7h0ZQoKg==";
       };
     };
+    "espree-4.0.0" = {
+      name = "espree";
+      packageName = "espree";
+      version = "4.0.0";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/espree/-/espree-4.0.0.tgz";
+        sha512 = "0m2i56iw7zgd1pvs6z7vvqhmidn0sgyyzcwq2v7yr3sqvmpqysnqmjmw73radg6haczqrbramfjbsl6zajm9b8llyn3jvkm5d65vali";
+      };
+    };
     "esprima-1.0.4" = {
       name = "esprima";
       packageName = "esprima";
@@ -10443,7 +10581,11 @@ let
       version = "2.1.0";
       src = fetchurl {
         url = "https://registry.npmjs.org/filenamify/-/filenamify-2.1.0.tgz";
+<<<<<<< HEAD
         sha512 = "ICw7NTT6RsDp2rnYKVd8Fu4cr6ITzGy3+u4vUujPkabyaz+03F24NWEX7fs5fp+kBonlaqPH8fAO2NM+SXt/JA==";
+=======
+        sha512 = "0j7yys97v9xh3phy73s6sp5i43a97vy77xys5v16nw5vp5l7xmz59lirzl54bzfzavnrk0klapirvhngibjkn5rvblw0ips6hsknb10";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "filestream-4.1.3" = {
@@ -11433,7 +11575,11 @@ let
       version = "1.2.0";
       src = fetchurl {
         url = "https://registry.npmjs.org/get-assigned-identifiers/-/get-assigned-identifiers-1.2.0.tgz";
+<<<<<<< HEAD
         sha512 = "mBBwmeGTrxEMO4pMaaf/uUEFHnYtwr8FTe8Y/mer4rcV/bye0qGm6pw1bGZFGStxC5O76c5ZAVBGnqHmOaJpdQ==";
+=======
+        sha512 = "1snk8irwshrwijh05cwxsdvjc5p2aqr8mk6qdcwxaka3llypkyibdz2mdkzw67g9l2vzhidfqg0ahdrzyknjk4a7c613bwkw6cp044q";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "get-browser-rtc-1.0.2" = {
@@ -11911,7 +12057,11 @@ let
       version = "11.7.0";
       src = fetchurl {
         url = "https://registry.npmjs.org/globals/-/globals-11.7.0.tgz";
+<<<<<<< HEAD
         sha512 = "K8BNSPySfeShBQXsahYB/AbbWruVOTyVpgoIDnl8odPpeSfP2J5QO2oLFFdl2j7GfDCtZj2bMKar2T49itTPCg==";
+=======
+        sha512 = "05czm4a7lzdkax662dksrmd61yccgnscmbi82va7d89xn6g4xwyklx1giwhw20alsakqfcmpdddn1pw04b6mv050nhy8zcjzi44vh1b";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "globals-9.18.0" = {
@@ -12145,7 +12295,20 @@ let
       version = "3.5.0";
       src = fetchurl {
         url = "https://registry.npmjs.org/gulp-less/-/gulp-less-3.5.0.tgz";
+<<<<<<< HEAD
         sha512 = "FQLY7unaHdTOXG0jlwxeBQcWoPPrTMQZRA7HfYwSNi9IPVx5l7GJEN72mG4ri2yigp/f/VNGUAJnFMJHBmH3iw==";
+=======
+        sha512 = "25zfq868z118rq2a1357zfzky1a4v4b5dp9ixny224v35vrbhylhbrn2a67viqf8hcw8k7byfh1c1q5bq69f8vdbk7d87fsx7pdh0hm";
+      };
+    };
+    "gulp-rename-1.3.0" = {
+      name = "gulp-rename";
+      packageName = "gulp-rename";
+      version = "1.3.0";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/gulp-rename/-/gulp-rename-1.3.0.tgz";
+        sha512 = "05f4r6zj2kx8ym90hpgsm51dfnz4c1aj585cw0wbj61jflza31wj4llqkfdndzvffbdn2swvczhnr4pncw4bkh5y0cl52zxpw3rjjww";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "gulp-sourcemaps-2.6.4" = {
@@ -12505,7 +12668,11 @@ let
       version = "1.1.4";
       src = fetchurl {
         url = "https://registry.npmjs.org/hash.js/-/hash.js-1.1.4.tgz";
+<<<<<<< HEAD
         sha512 = "A6RlQvvZEtFS5fLU43IDu0QUmBy+fDO9VMdTXvufKwIkt/rFfvICAViCax5fbDO4zdNzaC3/27ZhKUok5bAJyw==";
+=======
+        sha512 = "35hkc754i52jqdnvgzjss3ksg6vhcvcbwg6p0jq041g4zn5zavj80ibkzxmwly7ajyk6z5y3jc18i5v0drf7m7jwm9d24nrzd16b903";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "hasha-2.2.0" = {
@@ -13039,6 +13206,7 @@ let
         sha512 = "PH5GBkXqFxw5+4eKaKRIkD23y6vRd/IXSl7IldyJxEXpDH9SEIXRORkBtkGni/ae2P7RVOw6Wxypd2tGXhha1w==";
       };
     };
+<<<<<<< HEAD
     "hypercore-6.17.1" = {
       name = "hypercore";
       packageName = "hypercore";
@@ -13055,6 +13223,15 @@ let
       src = fetchurl {
         url = "https://registry.npmjs.org/hypercore-crypto/-/hypercore-crypto-1.0.0.tgz";
         sha512 = "xFwOnNlOt8L+SovC7dTNchKaNYJb5l8rKZZwpWQnCme1r7CU4Hlhp1RDqPES6b0OpS7DkTo9iU0GltQGkpsjMw==";
+=======
+    "hypercore-6.16.0" = {
+      name = "hypercore";
+      packageName = "hypercore";
+      version = "6.16.0";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/hypercore/-/hypercore-6.16.0.tgz";
+        sha512 = "15d7rbcm182fhq2z27vlg7mz3fvs8qjzw6s3vnm7pmvs46pz33qdm2rqs78nr5lw0wkhglyw7h2izj1l4sa3g8khww8syvdqk4mdbdh";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "hypercore-protocol-6.6.4" = {
@@ -13072,7 +13249,11 @@ let
       version = "9.14.0";
       src = fetchurl {
         url = "https://registry.npmjs.org/hyperdrive/-/hyperdrive-9.14.0.tgz";
+<<<<<<< HEAD
         sha512 = "LTgbsJ+9ZrdQfLaXXc01kQMttaicHhSOtUM3v/k7ORwXJziqQ2eMQ80+8Tfg67ja+w6zrdl5HYOK+mnlwQpCww==";
+=======
+        sha512 = "31l42n1wmlzm2l33mwxkbdk1vxxmf7bw0vz2gnd8f66fhxa70kif71r7gwvyds3nn7187lwm2sjs0wi6p6mv5xngi8bfrmxkyq1nf1d";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "hyperdrive-http-4.2.2" = {
@@ -13220,7 +13401,11 @@ let
       version = "3.3.10";
       src = fetchurl {
         url = "https://registry.npmjs.org/ignore/-/ignore-3.3.10.tgz";
+<<<<<<< HEAD
         sha512 = "Pgs951kaMm5GXP7MOvxERINe3gsaVjUWFm+UZPSq9xYriQAksyhg0csnS0KXSNRD5NmNdapXEpjxG49+AKh/ug==";
+=======
+        sha512 = "2x7za00gs7ipwcq29bslxcdv7j47m28jx14n9ybs5h2icr4024jn5ppmbs6953g2qb3amhs1gg5x0s48ky3mk7ybi36wchsb7kks2ry";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "ignore-by-default-1.0.1" = {
@@ -13526,6 +13711,7 @@ let
       version = "7.2.0";
       src = fetchurl {
         url = "https://registry.npmjs.org/insert-module-globals/-/insert-module-globals-7.2.0.tgz";
+<<<<<<< HEAD
         sha512 = "VE6NlW+WGn2/AeOMd496AHFYmE7eLKkUY6Ty31k4og5vmA3Fjuwe9v6ifH6Xx/Hz27QvdoMoviw1/pqWRB09Sw==";
       };
     };
@@ -13536,6 +13722,9 @@ let
       src = fetchurl {
         url = "https://registry.npmjs.org/insight/-/insight-0.10.1.tgz";
         sha512 = "kLGeYQkh18f8KuC68QKdi0iwUcIaayJVB/STpX7x452/7pAUm1yfG4giJwcxbrTh0zNYtc8kBR+6maLMOzglOQ==";
+=======
+        sha512 = "15ks7a4jsdgwd9cpql86xignkdz7wf7jxz7r8pyyqgfr3n51nc6y3m271cxzwm4ccaajb6y9sc5hw80ga7pg37306zps6lndyaqskjl";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "insight-0.8.4" = {
@@ -13778,7 +13967,11 @@ let
       version = "0.3.2";
       src = fetchurl {
         url = "https://registry.npmjs.org/is-arrayish/-/is-arrayish-0.3.2.tgz";
+<<<<<<< HEAD
         sha512 = "eVRqCvVlZbuw3GrM63ovNSNAeA1K16kaR/LRY/92w0zxQ5/1YzwblUX652i4Xs9RwAGjW9d9y6X88t8OaAJfWQ==";
+=======
+        sha512 = "1cmy0k81vgz5z55rdyxfnx307053ksyp1lfgyj5jldkqqzmkx1z2k63fvzn7lgj8wdakmsa1mw408rm5xxfpk3avjqbnrb5yl56lm3r";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "is-ascii-1.0.0" = {
@@ -16666,6 +16859,7 @@ let
         sha1 = "88328fd7d1ce7938b29283746f0b1bc126b24708";
       };
     };
+<<<<<<< HEAD
     "log4js-2.10.0" = {
       name = "log4js";
       packageName = "log4js";
@@ -16673,6 +16867,15 @@ let
       src = fetchurl {
         url = "https://registry.npmjs.org/log4js/-/log4js-2.10.0.tgz";
         sha512 = "NnhN9PjFF9zhxinAjlmDYvkqqrIW+yA3LLJAoTJ3fs6d1zru86OqQHfsxiUcc1kRq3z+faGR4DeyXUfiNbVxKQ==";
+=======
+    "log4js-2.9.0" = {
+      name = "log4js";
+      packageName = "log4js";
+      version = "2.9.0";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/log4js/-/log4js-2.9.0.tgz";
+        sha512 = "35x0hh4glvbvlbmw5rkcmi2cph9i8a6y9h9n89zh47p7r35hpw8y1664l23scridgmm5v1g8qa04dc4fgcrnq52bc72ppshxving6x6";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "loggly-1.1.1" = {
@@ -17005,7 +17208,11 @@ let
       version = "0.18.1";
       src = fetchurl {
         url = "https://registry.npmjs.org/mailgun-js/-/mailgun-js-0.18.1.tgz";
+<<<<<<< HEAD
         sha512 = "lvuMP14u24HS2uBsJEnzSyPMxzU2b99tQsIx1o6QNjqxjk8b3WvR+vq5oG1mjqz/IBYo+5gF+uSoDS0RkMVHmg==";
+=======
+        sha512 = "2d4gich24nhva74z82riyr82qhgzb4fcrns1fgszb8npp8v9y7b2finj27dccf289nxyvrn6p3wq8sbyd4j8v70vb983nrfbqzqrywn";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "mailparser-0.6.2" = {
@@ -18022,7 +18229,11 @@ let
       version = "0.5.21";
       src = fetchurl {
         url = "https://registry.npmjs.org/moment-timezone/-/moment-timezone-0.5.21.tgz";
+<<<<<<< HEAD
         sha512 = "j96bAh4otsgj3lKydm3K7kdtA3iKf2m6MY2iSYCzCm5a1zmHo1g+aK3068dDEeocLZQIS9kU8bsdQHLqEvgW0A==";
+=======
+        sha512 = "381dy0jx9r407dvy4adjjq8jhnirshi8g3ypx5dd0z5i8w777bmlvhanf04k8ld66x6jzwag01nsizfr9npdcjjvqiwidi83q19pplg";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "mongodb-1.2.14" = {
@@ -18214,6 +18425,7 @@ let
         sha1 = "400515e05b1924889cb61a1ec6054290a68e1207";
       };
     };
+<<<<<<< HEAD
     "ms-rest-2.3.6" = {
       name = "ms-rest";
       packageName = "ms-rest";
@@ -18221,6 +18433,15 @@ let
       src = fetchurl {
         url = "https://registry.npmjs.org/ms-rest/-/ms-rest-2.3.6.tgz";
         sha512 = "M+Lx9P7Wy4TeAk7jqPLwGS1QS1gvxF6Xo+OHv5j1g3Kcb44T/GTUuSjxTKarF6aKyeacZH1ZD++Nt7pcql7dDA==";
+=======
+    "ms-rest-2.3.5" = {
+      name = "ms-rest";
+      packageName = "ms-rest";
+      version = "2.3.5";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/ms-rest/-/ms-rest-2.3.5.tgz";
+        sha512 = "13djv33d74sykqbp9qn9slm3ql6nbzmn2d6rv41m7nyc0a0v5igcjidgv17vhlb4k5fsdb8vb0pgn6m676rmyql85n16lj8p9gwbz6b";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "ms-rest-azure-1.15.7" = {
@@ -18238,7 +18459,11 @@ let
       version = "2.5.7";
       src = fetchurl {
         url = "https://registry.npmjs.org/ms-rest-azure/-/ms-rest-azure-2.5.7.tgz";
+<<<<<<< HEAD
         sha512 = "e4lgB0z29Dx4ufu/c+PmEAYY1WXq98GYUBkE+iRx7WsxsN04lrM3B1vj8y+B8rKt7clPUE0niqB9VovVL8zvag==";
+=======
+        sha512 = "1mfzk1gsn5mczd0i8klsl2gr7nsvcpjh4pz7qsv0wvv75iqvnq32szdf4jgl10ra2cc3xzacpaih1hhwvip7gzvp5w3rx7n9h3n12bv";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "msgpack-1.0.2" = {
@@ -18571,7 +18796,11 @@ let
       version = "1.0.4";
       src = fetchurl {
         url = "https://registry.npmjs.org/nanoid/-/nanoid-1.0.4.tgz";
+<<<<<<< HEAD
         sha512 = "zWPAK2WibMbVda1DvhYbahj7DAXLMvSI4Ik7553nPyJ2p8I5qJr4/j/6kgHJalrOx4FRbbme2Oa6utdzr6I/tA==";
+=======
+        sha512 = "2s3z8mgfgbvmfp6v2gbjvaih73wwnkar40r5yizzvw9ma1rqakpc8izwyfyffw9w24g8cnb0l6gn63a3cbbwhxdfpawcv52clmw0qyd";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "nanolru-1.0.0" = {
@@ -18954,7 +19183,11 @@ let
       version = "2.4.3";
       src = fetchurl {
         url = "https://registry.npmjs.org/node-abi/-/node-abi-2.4.3.tgz";
+<<<<<<< HEAD
         sha512 = "b656V5C0628gOOA2kwcpNA/bxdlqYF9FvxJ+qqVX0ctdXNVZpS8J6xEUYir3WAKc7U0BH/NRlSpNbGsy+azjeg==";
+=======
+        sha512 = "1xf7b7r69mnqk9ajm8z67q19pnrq0jqywm6450ixc4jz9arsmf5vjyiayjslzhjpx2myq3av72xn3rl543r6dp070h6zsxlj1bpmbkg";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "node-alias-1.0.4" = {
@@ -18990,7 +19223,11 @@ let
       version = "4.3.3";
       src = fetchurl {
         url = "https://registry.npmjs.org/node-elm-compiler/-/node-elm-compiler-4.3.3.tgz";
+<<<<<<< HEAD
         sha512 = "DUqXaoEFcx0xqZnMyYniyEzTKcdBhAC5GAcNsRS4tiG3VR8tidwth73cr5/rc4NzbjXIk+Jje8P4VJI+fWXHuw==";
+=======
+        sha512 = "2xwfrbx7s959y63gdiy54y86mp770vkxfgszp5xhwnxr29d3xavf8dnp0ab238732wh1121qwlx6k68wa4wkk4rm4qiswq5h5m9fjhd";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "node-forge-0.6.23" = {
@@ -19101,6 +19338,7 @@ let
         sha512 = "5+MtH9t8tX6Aw6M+SeoyGR23XplNTOln3aTQ7El9tj/606bxea4GxYyvV4ymTmuoODz3GXQlLLQVdGkFLyIdDQ==";
       };
     };
+<<<<<<< HEAD
 <<<<<<< HEAD
     "node-red-node-twitter-1.0.1" = {
 =======
@@ -19118,6 +19356,8 @@ let
         url = "https://registry.npmjs.org/node-red-node-twitter/-/node-red-node-twitter-0.1.15.tgz";
         sha512 = "07v6lmlyb0hdg9l86gvlipvs3ahi64fgswkadz1frczpi293hydlbdsy7rb917nf7z0kpcsrnch9d92xwirf4p6yzfhkmdsanrb9ha0";
 =======
+=======
+>>>>>>> nodePackages: meguca: 1.0.7 update
     "node-red-node-twitter-1.0.1" = {
       name = "node-red-node-twitter";
       packageName = "node-red-node-twitter";
@@ -19125,8 +19365,11 @@ let
       src = fetchurl {
         url = "https://registry.npmjs.org/node-red-node-twitter/-/node-red-node-twitter-1.0.1.tgz";
         sha512 = "1348jbfx28lng73hc4m5y2jfnpcq7y8mykxn5yn3ryvn4720k5j1s3bv17wqvqdda97m3i28bj0ykzwrzckqpbvq124sri2a2d3l0rl";
+<<<<<<< HEAD
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
+=======
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "node-ssdp-2.9.1" = {
@@ -19624,6 +19867,7 @@ let
         sha1 = "3831db968451b9cf6aff9bf95925f1ef8e37b33f";
       };
     };
+<<<<<<< HEAD
 <<<<<<< HEAD
     "numeral-2.0.6" = {
       name = "numeral";
@@ -19648,6 +19892,8 @@ let
 =======
         sha512 = "24xrin7f593d6m3l1461j05p8lx8vw8fcii55q1zf04cgslah3qwcnqs7473kg56dlw5ncmbb2y0sklh1xmdkja14lh71jxvvh9hayy";
 =======
+=======
+>>>>>>> nodePackages: meguca: 1.0.7 update
     "numeral-2.0.6" = {
       name = "numeral";
       packageName = "numeral";
@@ -19655,8 +19901,20 @@ let
       src = fetchurl {
         url = "https://registry.npmjs.org/numeral/-/numeral-2.0.6.tgz";
         sha1 = "4ad080936d443c2561aed9f2197efffe25f4e506";
+<<<<<<< HEAD
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
+=======
+      };
+    };
+    "nwmatcher-1.4.4" = {
+      name = "nwmatcher";
+      packageName = "nwmatcher";
+      version = "1.4.4";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/nwmatcher/-/nwmatcher-1.4.4.tgz";
+        sha512 = "24xrin7f593d6m3l1461j05p8lx8vw8fcii55q1zf04cgslah3qwcnqs7473kg56dlw5ncmbb2y0sklh1xmdkja14lh71jxvvh9hayy";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "oauth-0.9.14" = {
@@ -19783,7 +20041,11 @@ let
       version = "1.0.12";
       src = fetchurl {
         url = "https://registry.npmjs.org/object-keys/-/object-keys-1.0.12.tgz";
+<<<<<<< HEAD
         sha512 = "FTMyFUm2wBcGHnH2eXmz7tC6IwlqQZ6mVZ+6dm6vZ4IQIHjs6FdNsQBuKGPuUUUY6NfJw2PshC08Tn6LzLDOag==";
+=======
+        sha512 = "1mcxc6cidz4wg1dhkn67hy9szl1hiaixrijhvh0n56mgs7cg0h110k7mxp7dflzank9whba14ivml7fndwpkxki3q31gh5n94ak4cqm";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "object-values-1.0.0" = {
@@ -20872,7 +21134,11 @@ let
       version = "0.0.1";
       src = fetchurl {
         url = "https://registry.npmjs.org/path-browserify/-/path-browserify-0.0.1.tgz";
+<<<<<<< HEAD
         sha512 = "BapA40NHICOS+USX9SN4tyhq+A2RrN/Ws5F0Z5aMHDp98Fl86lX8Oti8B7uN93L4Ifv4fHOEA+pQw87gmMO/lQ==";
+=======
+        sha512 = "2avzhwqw37c6l7a0f276z7qzchzhwppinxhgg6q7by5bskwb7q7sfhwijb6fx4ingbdzb4i1pw6la5pg0izb5s4z69268278gil1ah5";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "path-dirname-1.0.2" = {
@@ -21494,7 +21760,11 @@ let
       version = "6.0.23";
       src = fetchurl {
         url = "https://registry.npmjs.org/postcss/-/postcss-6.0.23.tgz";
+<<<<<<< HEAD
         sha512 = "soOk1h6J3VMTZtVeVpv15/Hpdl2cBLX3CAw4TAbkpTJiNPk9YP/zWcD1ND+xEtvyuuvKzbxliTOIyvkSeSJ6ag==";
+=======
+        sha512 = "1m7l8kr2bwwm21ki5jvrkfaxfxg5nqjn4zk9xf0b7rzyq1xz4s64cm5wh34qf0c13vva14wbmvfkwg7yndmcpnmcq9m7pc93vba90xj";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "prebuild-install-2.1.2" = {
@@ -21809,7 +22079,11 @@ let
       version = "15.6.2";
       src = fetchurl {
         url = "https://registry.npmjs.org/prop-types/-/prop-types-15.6.2.tgz";
+<<<<<<< HEAD
         sha512 = "3pboPvLiWD7dkI3qf3KbUe6hKFKa52w+AE0VCqECtf+QHAKgOL37tTaNCnuX1nAAQ4ZhyP+kYVKf8rLmJ/feDQ==";
+=======
+        sha512 = "06xxxr7wsrg57sjc6jgzj31hr1h0w6njxxhm39nnpxvsf5008f91zxm0ahhl5ad00z6rrwsa8la3vjikdr7zsldj3fkwn72y8zfi5ny";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "properties-1.2.1" = {
@@ -21971,7 +22245,11 @@ let
       version = "1.1.28";
       src = fetchurl {
         url = "https://registry.npmjs.org/psl/-/psl-1.1.28.tgz";
+<<<<<<< HEAD
         sha512 = "+AqO1Ae+N/4r7Rvchrdm432afjT9hqJRyBN3DQv9At0tPz4hIFSGKbq64fN9dVoCow4oggIIax5/iONx0r9hZw==";
+=======
+        sha512 = "1kn3gyjf7iqhzqydc4050i81sih4nkmgpry3fms563588117qzjvp82zl5hsxqkr18s51px6iz9lzg3csvqdp0vxlmzwdxy0za8w2pq";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "pstree.remy-1.1.0" = {
@@ -22529,7 +22807,11 @@ let
       version = "1.3.0";
       src = fetchurl {
         url = "https://registry.npmjs.org/random-access-storage/-/random-access-storage-1.3.0.tgz";
+<<<<<<< HEAD
         sha512 = "pdS9Mcb9TB7oICypPRALlheaSuszuAKmLVEPKJMuYor7R/zDuHh5ALuQoS+ox31XRwQUL+tDwWH2GPdyspwelA==";
+=======
+        sha512 = "2a1x75jfbviixk1q51ynbql0i3mfzf7m0ps345v01wpif63zi3zp2k25s9jh3si5nk05f1kxd59l5wn1c83va9c43l1wk7xqqqvvm55";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "random-bytes-1.0.0" = {
@@ -22619,7 +22901,11 @@ let
       version = "2.6.3";
       src = fetchurl {
         url = "https://registry.npmjs.org/raven/-/raven-2.6.3.tgz";
+<<<<<<< HEAD
         sha512 = "bKre7qlDW+y1+G2bUtCuntdDYc8o5v1T233t0vmJfbj8ttGOgLrGRlYB8saelVMW9KUAJNLrhFkAKOwFWFJonw==";
+=======
+        sha512 = "2gnhljq0pn2h02rhkmx4900lps1clwmkv3g40an8v3bm04fs6vgrf3xi7wx5vbxvd9zvri8rxhl7mwymv8556vdz2syqns3m7pdxakc";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "raw-body-0.0.3" = {
@@ -22676,6 +22962,7 @@ let
         sha512 = "9esiElv1BrZoI3rCDuOuKCBRbuApGGaDPQfjSflGxdy4oyzqghxu6klEkkVIvBje+FF0BX9coEv8KqW6X/7njw==";
       };
     };
+<<<<<<< HEAD
 <<<<<<< HEAD
     "raw-socket-1.6.2" = {
 =======
@@ -22693,6 +22980,8 @@ let
         url = "https://registry.npmjs.org/raw-socket/-/raw-socket-1.6.1.tgz";
         sha512 = "0fhy1r7pyl4v2zmjz1fmvqbdmjscib47pbc5di3cn965j7zj3y5h2bs8x0r131i4s7xj47c36na1cgpppp71kvdc1qs78y4bf7fpa45";
 =======
+=======
+>>>>>>> nodePackages: meguca: 1.0.7 update
     "raw-socket-1.6.2" = {
       name = "raw-socket";
       packageName = "raw-socket";
@@ -22700,8 +22989,11 @@ let
       src = fetchurl {
         url = "https://registry.npmjs.org/raw-socket/-/raw-socket-1.6.2.tgz";
         sha512 = "1ry9bwkiw9qpdhqrs5si04p79ijg9zicfqvin3igh3as13lxvhm8bc0l3gnn0cyyirlgzhrvbcsirlpxi1cgjpx4sr8yd65fc0qvf95";
+<<<<<<< HEAD
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
+=======
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "rc-0.4.0" = {
@@ -23118,6 +23410,15 @@ let
         sha512 = "ztaw4M1VqgMwl9HlPpOuiYgItcHlunW0He2fE6eNfT6E/CF2FtYi9ofOYe4mKntstYk0Fyh/rDRBdS3AnxjlrA==";
       };
     };
+    "regexp.prototype.flags-1.2.0" = {
+      name = "regexp.prototype.flags";
+      packageName = "regexp.prototype.flags";
+      version = "1.2.0";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/regexp.prototype.flags/-/regexp.prototype.flags-1.2.0.tgz";
+        sha512 = "2nfa64zq0npah9lmizjh5rli6snqyra4vp63kl7yqidc5kn47y88gkxinki77zd3ns7bfp5q6shi249ms9kxrfijwq07ajmrphb1mnf";
+      };
+    };
     "regexpp-1.1.0" = {
       name = "regexpp";
       packageName = "regexpp";
@@ -23502,7 +23803,11 @@ let
       version = "1.8.1";
       src = fetchurl {
         url = "https://registry.npmjs.org/resolve/-/resolve-1.8.1.tgz";
+<<<<<<< HEAD
         sha512 = "AicPrAC7Qu1JxPCZ9ZgCZlY35QgFnNqc+0LtbRNxnVw4TXvjQ72wnuL9JQcEBgXkI9JM8MsT9kaQoHcpCRJOYA==";
+=======
+        sha512 = "1h4w4h955vs1426yq9wpw2cs8iy81860h3jbzg2ksqbshz3gd6khp4xf49nvva2zffdm70513jkfmk60acgb6ghqi4yshmv02n0y9q2";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "resolve-dir-1.0.1" = {
@@ -23898,7 +24203,11 @@ let
       version = "6.2.1";
       src = fetchurl {
         url = "https://registry.npmjs.org/rxjs/-/rxjs-6.2.1.tgz";
+<<<<<<< HEAD
         sha512 = "OwMxHxmnmHTUpgO+V7dZChf3Tixf4ih95cmXjzzadULziVl/FKhHScGLj4goEw9weePVOH2Q0+GcCBUhKCZc/g==";
+=======
+        sha512 = "3z5q9i844ahi771sf87sf6mwdwp03qk5248z2y1953sh53zb64z6hkmv8y8z5y9wmyjiqjz5i7gf5qab6vmggh3lva7965734gk20rv";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "safe-buffer-5.0.1" = {
@@ -24324,6 +24633,7 @@ let
         sha1 = "935d240cdfe0f5805307fdfe967d88942a2cbcf0";
       };
     };
+<<<<<<< HEAD
 <<<<<<< HEAD
     "serve-handler-3.2.1" = {
       name = "serve-handler";
@@ -24334,13 +24644,21 @@ let
         sha512 = "4UYBO6zH61m5YUD54lJ1A8POOPmOOhBdNXJgy5/plzoOBcIluUJgmsayeI4af+QeUNPa5G5e609ycWTpJmKo2Q==";
 =======
     "serve-handler-3.1.1" = {
+=======
+    "serve-handler-3.2.1" = {
+>>>>>>> nodePackages: meguca: 1.0.7 update
       name = "serve-handler";
       packageName = "serve-handler";
-      version = "3.1.1";
+      version = "3.2.1";
       src = fetchurl {
+<<<<<<< HEAD
         url = "https://registry.npmjs.org/serve-handler/-/serve-handler-3.1.1.tgz";
         sha512 = "32qab4isx4xhvmqqllr6i3n69zgdzjqyff5wdll8d5wj6mv6v24vx1hbqx7hk0v35jnj4s896fi8cnrbcc85mf4z8xmhpbs2p9nrhp8";
 >>>>>>> nodePackages: meguca: 1.0.5 -> 1.0.7
+=======
+        url = "https://registry.npmjs.org/serve-handler/-/serve-handler-3.2.1.tgz";
+        sha512 = "3cshqi6x5j72wjgxdg6xr6ssd81xr3z3a77icn6k9h45f95q82hwflpx6gwnq3j6mfi0flfz4wcxhq3fm9f5ya0c6wmksy7mhxh2ip1";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "serve-index-1.7.3" = {
@@ -24574,7 +24892,11 @@ let
       version = "0.8.1";
       src = fetchurl {
         url = "https://registry.npmjs.org/shelljs/-/shelljs-0.8.1.tgz";
+<<<<<<< HEAD
         sha512 = "YA/iYtZpzFe5HyWVGrb02FjPxc4EMCfpoU/Phg9fQoyMC72u9598OUBrsU8IrtwAKG0tO8IYaqbaLIw+k3IRGA==";
+=======
+        sha512 = "0c12wlk7s62rnm6d8cc4frddll01p5f117v2ss075y9zxxfpl5qr322bw7qdksgl7ljfc04rv2wyn6qyjv1m5953ywmgk39srif43v0";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "shellwords-0.1.1" = {
@@ -24676,6 +24998,7 @@ let
         sha512 = "dU3TBVIGkP5Hzw6o74hJx+VzTBTX2rqIiLfugs0HdmdVQCQp76XGg2jlBCqfRJfW/n6/mUKTi+s3rnzX7SgbBA==";
       };
     };
+<<<<<<< HEAD
 <<<<<<< HEAD
     "simple-git-1.96.0" = {
 =======
@@ -24693,6 +25016,8 @@ let
         url = "https://registry.npmjs.org/simple-git/-/simple-git-1.95.1.tgz";
         sha512 = "3ssfxzdgj6ycrklss1hxrmwcfsncx9bccnsxrkdknw68p2g9is3j3dc2kk748jn0kky9q7ajdjqvv6k18n6qbj9llaiy5kh9k1i7mbj";
 =======
+=======
+>>>>>>> nodePackages: meguca: 1.0.7 update
     "simple-git-1.96.0" = {
       name = "simple-git";
       packageName = "simple-git";
@@ -24700,8 +25025,11 @@ let
       src = fetchurl {
         url = "https://registry.npmjs.org/simple-git/-/simple-git-1.96.0.tgz";
         sha512 = "0ywlgw61ydavyi2sw2yvzlha4yaxcasrzzkfkvwhv51qm1pciagcmchampclwjrs40wnn0ydhbh1krn1krsrfr6rjyx46k9j76fw1gs";
+<<<<<<< HEAD
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
+=======
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "simple-lru-cache-0.0.2" = {
@@ -25028,6 +25356,7 @@ let
         sha512 = "FL1b58BDrqS3A11lJ0zEdnJ3UOKqVxawAkF3k7F0CVN7VQ34aZrV+G8BZ1WC9ZL7NyrwsW0oviwsWDgRuVYtJg==";
       };
     };
+<<<<<<< HEAD
     "snyk-1.87.0" = {
       name = "snyk";
       packageName = "snyk";
@@ -25035,6 +25364,15 @@ let
       src = fetchurl {
         url = "https://registry.npmjs.org/snyk/-/snyk-1.87.0.tgz";
         sha1 = "8d35801eddaca1ffc3ecc2da1c7ae2dab9bf97d3";
+=======
+    "snyk-1.83.0" = {
+      name = "snyk";
+      packageName = "snyk";
+      version = "1.83.0";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/snyk/-/snyk-1.83.0.tgz";
+        sha1 = "207fb2f47306719f62664d2d2e8e807b294baea0";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "snyk-config-2.1.0" = {
@@ -25700,7 +26038,11 @@ let
       version = "1.1.0";
       src = fetchurl {
         url = "https://registry.npmjs.org/speedometer/-/speedometer-1.1.0.tgz";
+<<<<<<< HEAD
         sha512 = "z/wAiTESw2XVPssY2XRcme4niTc4S5FkkJ4gknudtVoc33Zil8TdTxHy5torRcgqMqksJV2Yz8HQcvtbsnw0mQ==";
+=======
+        sha512 = "2ck8z5jbgxp5l61ryc5s99cm4r2mj255gdfdwhi9zfw95v2fvgiqnmmkmxr484yj1j92jrq6y4jgvlrbisdj66b7vanbhqj664h1z6g";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "split-0.2.10" = {
@@ -26318,6 +26660,15 @@ let
         sha512 = "WoZ+B2ypng1dp4iFLF2kmZlwwlE19gmjgKuhL1FJfDgCREWb3ye3SDVHSzLH6bxfnvYmkCxbzkmWcQZHA4P//Q==";
       };
     };
+    "string.prototype.matchall-2.0.0" = {
+      name = "string.prototype.matchall";
+      packageName = "string.prototype.matchall";
+      version = "2.0.0";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/string.prototype.matchall/-/string.prototype.matchall-2.0.0.tgz";
+        sha512 = "3yzz0q38w3735j9rrdjr416ysg5zg79qwr4nirm92vjgpwv8m204f3w958jz8dbh2ihkxima71716crlifjr1c8lxfhv7m9dh3px1js";
+      };
+    };
     "string2compact-1.2.5" = {
       name = "string2compact";
       packageName = "string2compact";
@@ -26669,7 +27020,6 @@ let
         sha512 = "Ts0Mu/A1S1aZxEJNG88I4Oc9rcZSBFNac5e27yh4j2mqbhZSSzR1Ah79EYwSn9Zuh7lrlGD2cVGzw1RKGzyLSg==";
       };
     };
-<<<<<<< HEAD
     "supports-color-5.1.0" = {
       name = "supports-color";
       packageName = "supports-color";
@@ -26679,8 +27029,6 @@ let
         sha512 = "Ry0AwkoKjDpVKK4sV4h6o3UJmNRbjYm2uXhwfj3J56lMVdvnUNqzQVRztOOMGQ++w1K/TjNDFvpJk0F/LoeBCQ==";
       };
     };
-=======
->>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
     "supports-color-5.4.0" = {
       name = "supports-color";
       packageName = "supports-color";
@@ -26753,6 +27101,15 @@ let
         sha512 = "S7rnFITmBH1EnyKcvxBh1LjYeQMmnZtCXSEbHcH6S0NoKit24ZuFO/T1vDcLdYsLQkM188PVVhQmzKIuThNkKg==";
       };
     };
+    "table-4.0.3" = {
+      name = "table";
+      packageName = "table";
+      version = "4.0.3";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/table/-/table-4.0.3.tgz";
+        sha512 = "0m684sf5sicq9hlavaw7wrm8d10p2vm1cvvrxgl7f2rpqbn5cm6hhsbzb0is6r1bm19p7960dwxif6lc48bz712kx27s176hhafgfjb";
+      };
+    };
     "tabtab-1.3.2" = {
       name = "tabtab";
       packageName = "tabtab";
@@ -26859,7 +27216,11 @@ let
       version = "1.16.3";
       src = fetchurl {
         url = "https://registry.npmjs.org/tar-fs/-/tar-fs-1.16.3.tgz";
+<<<<<<< HEAD
         sha512 = "NvCeXpYx7OsmOh8zIOP/ebG55zZmxLE0etfWRbWok+q2Qo8x/vOR/IJT1taADXPe+jsiu9axDb3X4B+iIgNlKw==";
+=======
+        sha512 = "0mna0r2l8gy1mxx1nqxdfr27gxdwwqdh3bdclw2zj8z7ziiix1bdslkm2slbmnpg8sb3i366vkvkcbrzzij0cqz78kfpv1ijrg9xw1n";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "tar-pack-3.4.1" = {
@@ -27529,10 +27890,13 @@ let
       version = "1.0.1";
       src = fetchurl {
         url = "https://registry.npmjs.org/toxic/-/toxic-1.0.1.tgz";
+<<<<<<< HEAD
         sha512 = "WI3rIGdcaKULYg7KVoB0zcjikqvcYYvcuT6D89bFPz2rVR0Rl0PK6x8/X62rtdLtBKIE985NzVf/auTtGegIIg==";
+=======
+        sha512 = "0i0is0rxpj6mzsprm6wxxq4l82fvlmmmfnmygqzxg5475qi3masng9zqpbg70ryp7f8nqfwmf9f5j6dfj05djhfc85sas2wcwhfp3aq";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
-<<<<<<< HEAD
     "tr46-0.0.3" = {
       name = "tr46";
       packageName = "tr46";
@@ -27542,8 +27906,6 @@ let
         sha1 = "8184fd347dac9cdc185992f3a6622e14b9d9ab6a";
       };
     };
-=======
->>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
     "tr46-1.0.1" = {
       name = "tr46";
       packageName = "tr46";
@@ -27685,7 +28047,11 @@ let
       version = "1.9.3";
       src = fetchurl {
         url = "https://registry.npmjs.org/tslib/-/tslib-1.9.3.tgz";
+<<<<<<< HEAD
         sha512 = "4krF8scpejhaOgqzBEcGM7yDIEfi0/8+8zDRZhNZZ2kjmHJ4hv3zCbQWxoJGz1iw5U0Jl0nma13xzHXcncMavQ==";
+=======
+        sha512 = "2yimhwxviswrwaxdgk4k5q99pjv0n6g8s1cc5ml17rzv1kqfac26sb7b49ndl9hyczgzlz28wh87g1k0r3h9cqa79d3hyi9qzrcajp2";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "tsscmp-1.0.5" = {
@@ -27892,7 +28258,11 @@ let
       version = "2.9.2";
       src = fetchurl {
         url = "https://registry.npmjs.org/typescript/-/typescript-2.9.2.tgz";
+<<<<<<< HEAD
         sha512 = "Gr4p6nFNaoufRIY4NMdpQRNmgxVIGMs4Fcu/ujdYk3nAZqk7supzBE9idmvfZIlH/Cuj//dvi+019qEue9lV0w==";
+=======
+        sha512 = "39mbnbv5shzcdgdidpzgzx35gy4g2b4vxmpcqjg0irymcivm5kc0yckb0vvmgyb2lwcn6282n1nc4s1d73k8f468jgqnsjdf7m2kghs";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "typewise-1.0.3" = {
@@ -28006,10 +28376,26 @@ let
     "uglify-js-3.4.2" = {
       name = "uglify-js";
       packageName = "uglify-js";
+<<<<<<< HEAD
       version = "3.4.2";
       src = fetchurl {
         url = "https://registry.npmjs.org/uglify-js/-/uglify-js-3.4.2.tgz";
         sha512 = "/kVQDzwiE9Vy7Y63eMkMozF4jIt0C2+xHctF9YpqNWdE/NLOuMurshkpoYGUlAbeYhACPv0HJPIHJul0Ak4/uw==";
+=======
+      version = "3.3.28";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/uglify-js/-/uglify-js-3.3.28.tgz";
+        sha512 = "25lqpkcyapxq7ql7s778zwxm8mn0h2ir7m3nimvfnbs7myrv1aj5c3xgvvv1nbzvxrhs340gxfmqhpmgd7sqlhfd4icqwisl3ymri7b";
+      };
+    };
+    "uglify-js-3.4.1" = {
+      name = "uglify-js";
+      packageName = "uglify-js";
+      version = "3.4.1";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/uglify-js/-/uglify-js-3.4.1.tgz";
+        sha512 = "2hafajm9v9l1if7nqn9kwngd1yrrra3m9hgbjpx4wffqh9a589cwid6bx18l9pfj7cwf90hlk2nim0akl9dvhww5ddc1zg4fsiq4dr1";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "uglify-to-browserify-1.0.2" = {
@@ -28021,6 +28407,7 @@ let
         sha1 = "6e0924d6bda6b5afe349e39a6d632850a0f882b7";
       };
     };
+<<<<<<< HEAD
     "uglifyjs-webpack-plugin-1.2.7" = {
       name = "uglifyjs-webpack-plugin";
       packageName = "uglifyjs-webpack-plugin";
@@ -28028,6 +28415,15 @@ let
       src = fetchurl {
         url = "https://registry.npmjs.org/uglifyjs-webpack-plugin/-/uglifyjs-webpack-plugin-1.2.7.tgz";
         sha512 = "1VicfKhCYHLS8m1DCApqBhoulnASsEoJ/BvpUpP4zoNAPpKzdH+ghk0olGJMmwX2/jprK2j3hAHdUbczBSy2FA==";
+=======
+    "uglifyjs-webpack-plugin-1.2.6" = {
+      name = "uglifyjs-webpack-plugin";
+      packageName = "uglifyjs-webpack-plugin";
+      version = "1.2.6";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/uglifyjs-webpack-plugin/-/uglifyjs-webpack-plugin-1.2.6.tgz";
+        sha512 = "2vaj7gmcrpn4k2hb1rnv4zx4lrqzwlvq3sxadjsdm1yw40pyw0rvaahx44jmq71ipv81bd7h7jjfkjpr0c8zpdcz93vcnv3m3hzscrl";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "uid-0.0.2" = {
@@ -28162,7 +28558,11 @@ let
       version = "1.1.2";
       src = fetchurl {
         url = "https://registry.npmjs.org/undeclared-identifiers/-/undeclared-identifiers-1.1.2.tgz";
+<<<<<<< HEAD
         sha512 = "13EaeocO4edF/3JKime9rD7oB6QI8llAGhgn5fKOPyfkJbRb6NFv9pYV6dFEmpa4uRjKeBqLZP8GpuzqHlKDMQ==";
+=======
+        sha512 = "0qq6lhyxbnac1pzcj5ily6a32wvi5ls8k8yj5cnyrpx3s2vnhjy89rzivrfa9qq3905kwh8lh3yhgmcpmkqljkjzx2ygq8fhxx1lwfp";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "undefsafe-2.0.2" = {
@@ -28387,7 +28787,11 @@ let
       version = "0.1.2";
       src = fetchurl {
         url = "https://registry.npmjs.org/universalify/-/universalify-0.1.2.tgz";
+<<<<<<< HEAD
         sha512 = "rBJeI5CXAlmy1pV+617WB9J63U6XcazHHF2f2dbJix4XzpUF0RS3Zbj0FGIOCAva5P/d/GBOYaACQ1w+0azUkg==";
+=======
+        sha512 = "29d9b6i7rf460m0c5761z6xzzjdl2q81ri19x5qcnvi9l85jp71f7lbr7bdk7sx3k3sqwcp9vfpmlh7srgfnzlmssr5j0lpj0imw4mc";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "unix-crypt-td-js-1.0.0" = {
@@ -29196,7 +29600,11 @@ let
       version = "2.2.0";
       src = fetchurl {
         url = "https://registry.npmjs.org/vinyl/-/vinyl-2.2.0.tgz";
+<<<<<<< HEAD
         sha512 = "MBH+yP0kC/GQ5GwBqrTPTzEfiiLjta7hTtvQtbxBgTeSXsmKQRQecjibMbxIXzVT3Y9KJK+drOz1/k+vsu8Nkg==";
+=======
+        sha512 = "290vvxjmx7zxxgcmjfsy92aizfm6daz92y336rqf8g18hcar5g94dw186ybbl6v9vhsxdg34a51ycagrysal0bcwj8g22r4zp4gw49h";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "vinyl-file-2.0.0" = {
@@ -29268,7 +29676,11 @@ let
       version = "1.1.0";
       src = fetchurl {
         url = "https://registry.npmjs.org/vm-browserify/-/vm-browserify-1.1.0.tgz";
+<<<<<<< HEAD
         sha512 = "iq+S7vZJE60yejDYM0ek6zg308+UZsdtPExWP9VZoCFCz1zkJoXFnAX7aZfd/ZwrkidzdUZL0C/ryW+JwAiIGw==";
+=======
+        sha512 = "0dqh260i5pwksrgs15lcxbk4y92p77xvnbnkyq5kk2qa9p4bk7l48d0b7akymjc7inwfrllrz9kff7bli3k7n1hg8ras4s9yvp95bwa";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "voc-1.1.0" = {
@@ -29322,7 +29734,11 @@ let
       version = "4.0.1";
       src = fetchurl {
         url = "https://registry.npmjs.org/vscode-languageclient/-/vscode-languageclient-4.0.1.tgz";
+<<<<<<< HEAD
         sha512 = "0fuBZj9pMkeJ8OMyIvSGeRaRVhUaJt+yeFxi7a3sz/AbrngQdcxOovMXPgKuieoBSBKS05gXPS88BsWpJZfBkA==";
+=======
+        sha512 = "28c35r5m72hcg1g7lbrilwj29403sl9mq13w5zkl97cqx8hg2p1pw6gxjnysqjwg2rdy9hs2mb925krhvs24cp3y24lfck97xk83yyi";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "vscode-languageserver-4.0.0" = {
@@ -29340,7 +29756,11 @@ let
       version = "4.2.1";
       src = fetchurl {
         url = "https://registry.npmjs.org/vscode-languageserver/-/vscode-languageserver-4.2.1.tgz";
+<<<<<<< HEAD
         sha512 = "5WAxaK1nEpe52ZaWNMqmd6rO5CIE72J/7UkGKPUTdGa0l0haWHS69tpRz+LetBlgTpP7PYacl4xhDaLZv82a+g==";
+=======
+        sha512 = "3x9mkdzv6i0sqccjyf8cggvjd7606dlvvicylfsysx78n2s92bv8rkl2gsjh1j9xmzn5vq44bjcxakplv5395lnv6wrf4k7mml32q75";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "vscode-languageserver-protocol-3.6.0" = {
@@ -29358,7 +29778,11 @@ let
       version = "3.8.1";
       src = fetchurl {
         url = "https://registry.npmjs.org/vscode-languageserver-protocol/-/vscode-languageserver-protocol-3.8.1.tgz";
+<<<<<<< HEAD
         sha512 = "KdeetvQ2JavRiuE9afNrV5+xJZocj7NGPQwH4kpSFw5cp+0wijv87qgXfSEvmwPUaknhMBoSuSrSIG/LRrzWJQ==";
+=======
+        sha512 = "0jxdg26rdpj1liap491lc7195md80wv5whps5x8xvy3p2ihxnkmq3hpa95f41qc7m3b73qwk8jv37spdgrnjgg1ib8sn99nyjv9xmr9";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "vscode-languageserver-types-3.8.2" = {
@@ -29455,7 +29879,6 @@ let
         sha1 = "79691584d98607f5070bd3b70a40e6bb22e401eb";
       };
     };
-<<<<<<< HEAD
     "webidl-conversions-2.0.1" = {
       name = "webidl-conversions";
       packageName = "webidl-conversions";
@@ -29465,8 +29888,6 @@ let
         sha1 = "3bf8258f7d318c7443c36f2e169402a1a6703506";
       };
     };
-=======
->>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
     "webidl-conversions-4.0.2" = {
       name = "webidl-conversions";
       packageName = "webidl-conversions";
@@ -29534,7 +29955,6 @@ let
       name = "whatwg-url";
       packageName = "whatwg-url";
       version = "6.4.1";
-<<<<<<< HEAD
       src = fetchurl {
         url = "https://registry.npmjs.org/whatwg-url/-/whatwg-url-6.4.1.tgz";
         sha512 = "FwygsxsXx27x6XXuExA/ox3Ktwcbf+OAvrKmLulotDAiO1Q6ixchPFaHYsis2zZBZSJTR0+dR+JVtf7MlbqZjw==";
@@ -29547,11 +29967,6 @@ let
       src = fetchurl {
         url = "https://registry.npmjs.org/whatwg-url-compat/-/whatwg-url-compat-0.6.5.tgz";
         sha1 = "00898111af689bb097541cd5a45ca6c8798445bf";
-=======
-      src = fetchurl {
-        url = "https://registry.npmjs.org/whatwg-url/-/whatwg-url-6.4.1.tgz";
-        sha512 = "27rkflmrkzbamg28yflyisk49jl2dnvmk4651sn7hhig2rsahxj4c5ld3ljx9mjps0f6zqv0yvwl7d37w817vkmx7qnxiqp3frs030p";
->>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
       };
     };
     "when-3.4.6" = {
@@ -29785,7 +30200,11 @@ let
       version = "2.4.3";
       src = fetchurl {
         url = "https://registry.npmjs.org/winston/-/winston-2.4.3.tgz";
+<<<<<<< HEAD
         sha512 = "GYKuysPz2pxYAVJD2NPsDLP5Z79SDEzPm9/j4tCjkF/n89iBNGBMJcR+dMUqxgPNgoSs6fVygPi+Vl2oxIpBuw==";
+=======
+        sha512 = "2xl32n4m1fmdgpqh1rgbsdchj1cs0y65b2p8zn44m660d41v3ryfpwhlg8f5qyzkg7lq32jpxkzkcqcxk9xhhsj05c9rnpkqg5ax0hr";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "with-4.0.3" = {
@@ -30001,7 +30420,11 @@ let
       version = "5.2.1";
       src = fetchurl {
         url = "https://registry.npmjs.org/ws/-/ws-5.2.1.tgz";
+<<<<<<< HEAD
         sha512 = "2NkHdPKjDBj3CHdnAGNpmlliryKqF+n9MYXX7/wsVC4yqYocKreKNjydPDvT3wShAZnndlM0RytEfTALCDvz7A==";
+=======
+        sha512 = "3ng6fq81cq7si1b8ws56xp7k40s216zscxkr79w6s5bfahwialk4bjl5kyfzmw567yyj5xa4apn4ncsd5ih0rvp13vih353y9s0gnfq";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "wtf-8-1.0.0" = {
@@ -30605,7 +31028,11 @@ let
       version = "2.3.0";
       src = fetchurl {
         url = "https://registry.npmjs.org/yeoman-environment/-/yeoman-environment-2.3.0.tgz";
+<<<<<<< HEAD
         sha512 = "PHSAkVOqYdcR+C+Uht1SGC4eVD/9OhygYFkYaI66xF8vKIeS1RNYay+umj2ZrQeJ50tF5Q/RSO6qGDz9y3Ifug==";
+=======
+        sha512 = "2x1ywnbzly1iapf938hzra59gkqj1xdk4yrmbigddc17mcjhwl2ypy4pa76h62rc2h1qfpx7xa1wbhqabfqd51gz08xfqdaaf8q0x1w";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "yosay-2.0.2" = {
@@ -30935,6 +31362,7 @@ in
       sha512 = "9OBihy+L53g9ALssKTY/vTWEiz8mGEJ1asWiCdfPdQ1Uf++tewiNrN7Fq2Eb6ZYtvK0BYvPZlh3bHguKmKO3yA==";
     };
     dependencies = [
+<<<<<<< HEAD
 <<<<<<< HEAD
       sources."@types/node-8.10.20"
 =======
@@ -30949,6 +31377,9 @@ in
       sources."@types/tough-cookie-2.3.3"
       sources."@types/uuid-3.4.3"
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
+=======
+      sources."@types/node-8.10.20"
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."JSV-4.0.2"
       sources."adal-node-0.1.28"
       sources."ajv-5.5.2"
@@ -31217,7 +31648,11 @@ in
       sources."minimist-0.0.8"
       sources."mkdirp-0.5.1"
       sources."moment-2.22.2"
+<<<<<<< HEAD
       (sources."ms-rest-2.3.6" // {
+=======
+      (sources."ms-rest-2.3.5" // {
+>>>>>>> nodePackages: meguca: 1.0.7 update
         dependencies = [
           sources."through-2.3.8"
           sources."tunnel-0.0.5"
@@ -31226,6 +31661,7 @@ in
       (sources."ms-rest-azure-2.5.7" // {
         dependencies = [
 <<<<<<< HEAD
+<<<<<<< HEAD
 =======
 <<<<<<< HEAD
           sources."@types/node-9.6.20"
@@ -31233,6 +31669,8 @@ in
           sources."@types/node-9.6.21"
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
+=======
+>>>>>>> nodePackages: meguca: 1.0.7 update
           sources."async-2.6.0"
         ];
       })
@@ -31619,7 +32057,15 @@ in
       sources."minimatch-3.0.4"
       sources."minimist-0.0.8"
       sources."mkdirp-0.5.1"
+<<<<<<< HEAD
       sources."module-deps-6.1.0"
+=======
+      (sources."module-deps-6.1.0" // {
+        dependencies = [
+          sources."minimist-1.2.0"
+        ];
+      })
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."once-1.4.0"
       sources."os-browserify-0.3.0"
       sources."pako-1.0.6"
@@ -31934,12 +32380,16 @@ in
       sources."qap-3.3.1"
       sources."qs-0.5.6"
       sources."query-string-1.0.1"
+<<<<<<< HEAD
       (sources."random-access-file-2.0.1" // {
         dependencies = [
           sources."minimist-0.0.8"
           sources."mkdirp-0.5.1"
         ];
       })
+=======
+      sources."random-access-file-2.0.1"
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."random-access-storage-1.3.0"
       sources."random-iterate-1.0.1"
       sources."randombytes-2.0.6"
@@ -32237,6 +32687,7 @@ in
       sources."balanced-match-1.0.0"
       sources."base64-js-1.3.0"
       sources."bcrypt-pbkdf-1.0.1"
+<<<<<<< HEAD
 <<<<<<< HEAD
       sources."big-integer-1.6.32"
 =======
@@ -32246,6 +32697,9 @@ in
       sources."big-integer-1.6.31"
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
+=======
+      sources."big-integer-1.6.31"
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."block-stream-0.0.9"
       sources."bn.js-4.11.8"
       sources."body-parser-1.18.2"
@@ -32317,16 +32771,27 @@ in
       sources."cookie-signature-1.0.6"
       sources."cordova-app-hello-world-3.12.0"
       sources."cordova-common-2.2.4"
+<<<<<<< HEAD
       (sources."cordova-create-1.1.2" // {
+=======
+      sources."cordova-create-1.1.2"
+      (sources."cordova-fetch-1.3.0" // {
+>>>>>>> nodePackages: meguca: 1.0.7 update
         dependencies = [
           sources."q-1.0.1"
           sources."shelljs-0.3.0"
         ];
       })
+<<<<<<< HEAD
       (sources."cordova-fetch-1.3.0" // {
         dependencies = [
           sources."glob-7.1.2"
           sources."shelljs-0.7.8"
+=======
+      (sources."cordova-js-4.2.3" // {
+        dependencies = [
+          sources."isarray-2.0.4"
+>>>>>>> nodePackages: meguca: 1.0.7 update
         ];
       })
       sources."cordova-js-4.2.4"
@@ -32337,6 +32802,11 @@ in
           sources."nopt-4.0.1"
           sources."plist-2.0.1"
           sources."q-1.0.1"
+<<<<<<< HEAD
+=======
+          sources."qs-6.3.2"
+          sources."safe-buffer-5.1.1"
+>>>>>>> nodePackages: meguca: 1.0.7 update
           sources."shelljs-0.3.0"
           sources."underscore-1.8.3"
           sources."xmlbuilder-8.2.2"
@@ -32423,6 +32893,7 @@ in
       sources."generate-function-2.0.0"
       sources."generate-object-property-1.2.0"
       sources."get-assigned-identifiers-1.2.0"
+<<<<<<< HEAD
       (sources."getpass-0.1.7" // {
         dependencies = [
           sources."assert-plus-1.0.0"
@@ -32434,6 +32905,11 @@ in
           sources."object-assign-3.0.0"
         ];
       })
+=======
+      sources."getpass-0.1.7"
+      sources."glob-5.0.15"
+      sources."got-3.3.1"
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."graceful-fs-4.1.11"
       sources."har-validator-2.0.6"
       sources."has-1.0.3"
@@ -32626,12 +33102,16 @@ in
       sources."rechoir-0.6.2"
       sources."registry-url-3.1.0"
       sources."repeating-1.1.3"
+<<<<<<< HEAD
       (sources."request-2.79.0" // {
         dependencies = [
           sources."qs-6.3.2"
           sources."uuid-3.3.0"
         ];
       })
+=======
+      sources."request-2.79.0"
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."resolve-1.8.1"
       sources."restore-cursor-1.0.1"
       (sources."rimraf-2.6.2" // {
@@ -32655,6 +33135,7 @@ in
       sources."shell-quote-1.6.1"
       sources."shelljs-0.5.3"
       sources."simple-concat-1.0.0"
+<<<<<<< HEAD
       (sources."simple-plist-0.2.1" // {
         dependencies = [
           sources."base64-js-1.1.2"
@@ -32662,6 +33143,9 @@ in
           sources."xmlbuilder-8.2.2"
         ];
       })
+=======
+      sources."simple-plist-0.2.1"
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."slash-1.0.0"
       sources."slide-1.1.6"
       sources."sntp-1.0.9"
@@ -33014,6 +33498,16 @@ in
       (sources."dat-json-1.0.2" // {
         dependencies = [
           sources."dat-encoding-4.0.2"
+<<<<<<< HEAD
+=======
+          sources."debug-2.6.9"
+        ];
+      })
+      sources."dat-link-resolve-2.2.0"
+      (sources."dat-log-1.1.1" // {
+        dependencies = [
+          sources."process-nextick-args-1.0.7"
+>>>>>>> nodePackages: meguca: 1.0.7 update
         ];
       })
       sources."dat-link-resolve-2.2.0"
@@ -33103,6 +33597,7 @@ in
       sources."has-flag-3.0.0"
       sources."http-methods-0.1.0"
       sources."http-signature-1.2.0"
+<<<<<<< HEAD
       (sources."hypercore-6.17.1" // {
         dependencies = [
           sources."process-nextick-args-1.0.7"
@@ -33111,12 +33606,20 @@ in
       })
       sources."hypercore-crypto-1.0.0"
       (sources."hypercore-protocol-6.6.4" // {
+=======
+      (sources."hypercore-6.16.0" // {
+>>>>>>> nodePackages: meguca: 1.0.7 update
         dependencies = [
           sources."varint-5.0.0"
         ];
       })
+<<<<<<< HEAD
       sources."hyperdrive-9.14.0"
       (sources."hyperdrive-http-4.2.2" // {
+=======
+      sources."hypercore-protocol-6.6.4"
+      (sources."hyperdrive-9.14.0" // {
+>>>>>>> nodePackages: meguca: 1.0.7 update
         dependencies = [
           sources."pump-1.0.3"
         ];
@@ -33227,11 +33730,15 @@ in
       sources."punycode-1.4.1"
       sources."qs-6.5.2"
       sources."random-access-file-2.0.1"
+<<<<<<< HEAD
       (sources."random-access-memory-2.4.0" // {
         dependencies = [
           sources."process-nextick-args-1.0.7"
         ];
       })
+=======
+      sources."random-access-memory-2.4.0"
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."random-access-storage-1.3.0"
       (sources."randomatic-3.0.0" // {
         dependencies = [
@@ -33344,7 +33851,11 @@ in
     version = "0.2.15";
     src = fetchurl {
       url = "https://registry.npmjs.org/dhcp/-/dhcp-0.2.15.tgz";
+<<<<<<< HEAD
       sha512 = "oIuRtSWj6UEU6zNEddKyE4P+fFrbZOMIaTWF8VS76hqzAln1myOtaG5zvTwF0UiD+bCmlJVFh8kcWf/kq7pksg==";
+=======
+      sha512 = "2r69fmbwkzmj769hx2rb556n3wq6j6i0lybswvfd2nj76zmb41b66papdag319md44f6r6vb9ygx0qknb97ai1kxca43sd34nsr32x0";
+>>>>>>> nodePackages: meguca: 1.0.7 update
     };
     dependencies = [
       sources."minimist-1.2.0"
@@ -33670,10 +34181,17 @@ in
   elasticdump = nodeEnv.buildNodePackage {
     name = "elasticdump";
     packageName = "elasticdump";
+<<<<<<< HEAD
     version = "3.3.18";
     src = fetchurl {
       url = "https://registry.npmjs.org/elasticdump/-/elasticdump-3.3.18.tgz";
       sha512 = "bfdM9Dy7PeZQnNTEOt8JQCDv+nOQxQJgijLbP7LRg/bAYt6JcKNyGzUp+25iXhoZLd+X3RmLD55yh3hSIsKfAw==";
+=======
+    version = "3.3.17";
+    src = fetchurl {
+      url = "https://registry.npmjs.org/elasticdump/-/elasticdump-3.3.17.tgz";
+      sha512 = "0vnasf7pkbax7388qv4x5lmrm83s4wb1q182bkxb6zs8jf1lgxh372gyim6dg9rhj7vx7rck3jn6a7dvi4rwzyfl3zmswh894zh7xkp";
+>>>>>>> nodePackages: meguca: 1.0.7 update
     };
     dependencies = [
       sources."JSONStream-1.3.3"
@@ -33682,6 +34200,7 @@ in
       sources."assert-plus-1.0.0"
       sources."async-2.6.1"
       sources."asynckit-0.4.0"
+<<<<<<< HEAD
 <<<<<<< HEAD
       sources."aws-sdk-2.265.1"
 =======
@@ -33691,6 +34210,9 @@ in
       sources."aws-sdk-2.254.1"
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
+=======
+      sources."aws-sdk-2.263.1"
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."aws-sign2-0.7.0"
       sources."aws4-1.7.0"
       sources."base64-js-1.3.0"
@@ -34086,14 +34608,28 @@ in
       sources."has-symbol-support-x-1.4.2"
       sources."has-to-string-tag-x-1.4.1"
       sources."home-or-tmp-2.0.0"
+<<<<<<< HEAD
       sources."hosted-git-info-2.6.1"
       sources."import-jsx-1.3.0"
+=======
+      sources."hosted-git-info-2.6.0"
+      (sources."import-jsx-1.3.0" // {
+        dependencies = [
+          sources."ansi-regex-2.1.1"
+          sources."has-ansi-2.0.0"
+        ];
+      })
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."imurmurhash-0.1.4"
       sources."indent-string-3.2.0"
       (sources."ink-0.3.1" // {
         dependencies = [
           sources."ansi-styles-3.2.1"
           sources."chalk-2.4.1"
+<<<<<<< HEAD
+=======
+          sources."strip-ansi-4.0.0"
+>>>>>>> nodePackages: meguca: 1.0.7 update
           sources."supports-color-5.4.0"
         ];
       })
@@ -34246,10 +34782,17 @@ in
   eslint = nodeEnv.buildNodePackage {
     name = "eslint";
     packageName = "eslint";
+<<<<<<< HEAD
     version = "5.0.1";
     src = fetchurl {
       url = "https://registry.npmjs.org/eslint/-/eslint-5.0.1.tgz";
       sha512 = "D5nG2rErquLUstgUaxJlWB5+gu+U/3VDY0fk/Iuq8y9CUFy/7Y6oF4N2cR1tV8knzQvciIbfqfohd359xTLIKQ==";
+=======
+    version = "5.0.0";
+    src = fetchurl {
+      url = "https://registry.npmjs.org/eslint/-/eslint-5.0.0.tgz";
+      sha512 = "0127ahzbflhc6hx78rgfx200waslqq5gxi2a9bxjybzyr9h99k9hd8nrx1qf9vsvnfbdhckjwm1sx1ady1hhj8w217v0ayyj9c1h39h";
+>>>>>>> nodePackages: meguca: 1.0.7 update
     };
     dependencies = [
       sources."acorn-5.7.1"
@@ -35014,6 +35557,7 @@ in
       sources."microee-0.0.6"
       sources."minilog-3.1.0"
       sources."ms-2.0.0"
+<<<<<<< HEAD
 <<<<<<< HEAD
       sources."simple-git-1.96.0"
 =======
@@ -35023,6 +35567,9 @@ in
       sources."simple-git-1.96.0"
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
+=======
+      sources."simple-git-1.96.0"
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."tabtab-git+https://github.com/mixu/node-tabtab.git"
     ];
     buildInputs = globalBuildInputs;
@@ -36197,6 +36744,7 @@ in
   javascript-typescript-langserver = nodeEnv.buildNodePackage {
     name = "javascript-typescript-langserver";
     packageName = "javascript-typescript-langserver";
+<<<<<<< HEAD
 <<<<<<< HEAD
     version = "2.10.0";
     src = fetchurl {
@@ -36215,6 +36763,12 @@ in
       sha512 = "0f3mqalx44w1zfhy6vl299rp18mg4s35gass533sgw7hr7dcf6vzwy3dcik1ncl0xss1bbs4vi7a3mbxhrddm7pd2r36hmpgnp29hn5";
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
+=======
+    version = "2.10.0";
+    src = fetchurl {
+      url = "https://registry.npmjs.org/javascript-typescript-langserver/-/javascript-typescript-langserver-2.10.0.tgz";
+      sha512 = "22z8vbjh8g3djcmm664zzb4qg65jgi95k381y9sc9nfdp52ykqg858v98fbj6cmjx9rhydrfpimb4rjb9bs9z7spa2z15qciyb0xhnb";
+>>>>>>> nodePackages: meguca: 1.0.7 update
     };
     dependencies = [
       sources."ansi-color-0.2.1"
@@ -36272,6 +36826,7 @@ in
       sources."type-detect-4.0.8"
       sources."typescript-2.8.3"
       sources."vscode-jsonrpc-3.6.2"
+<<<<<<< HEAD
 <<<<<<< HEAD
       sources."vscode-languageserver-4.2.1"
       sources."vscode-languageserver-protocol-3.8.1"
@@ -36284,6 +36839,10 @@ in
       })
       sources."vscode-languageserver-protocol-3.5.1"
 >>>>>>> nodePackages: meguca: 1.0.5 -> 1.0.7
+=======
+      sources."vscode-languageserver-4.2.1"
+      sources."vscode-languageserver-protocol-3.8.1"
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."vscode-languageserver-types-3.8.2"
       sources."vscode-uri-1.0.5"
       sources."wrappy-1.0.2"
@@ -36586,6 +37145,7 @@ in
   json-server = nodeEnv.buildNodePackage {
     name = "json-server";
     packageName = "json-server";
+<<<<<<< HEAD
 <<<<<<< HEAD
     version = "0.14.0";
     src = fetchurl {
@@ -36598,12 +37158,17 @@ in
       url = "https://registry.npmjs.org/json-server/-/json-server-0.13.0.tgz";
       sha512 = "0lz3n3y62gvdiqazgqbpfb9pdxwjvrjaagzs46ihsl6h6k18d7qmcw6bxiv30jkm3b6alb6p0l48jrym12sksx23am9bmibx45jwiq2";
 =======
+=======
+>>>>>>> nodePackages: meguca: 1.0.7 update
     version = "0.14.0";
     src = fetchurl {
       url = "https://registry.npmjs.org/json-server/-/json-server-0.14.0.tgz";
       sha512 = "2h1d9wf557i5nxbh5fygbgjd7vywandxnm7cpwyxnzmxqw8mvrnsmcj1m87b2zlxlpvigwq8jqc7igshb0zpfkw1bjs4fskpl0m25gi";
+<<<<<<< HEAD
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
+=======
+>>>>>>> nodePackages: meguca: 1.0.7 update
     };
     dependencies = [
       sources."accepts-1.3.5"
@@ -36893,7 +37458,11 @@ in
     version = "2.0.4";
     src = fetchurl {
       url = "https://registry.npmjs.org/karma/-/karma-2.0.4.tgz";
+<<<<<<< HEAD
       sha512 = "32yhTwoi6BZgJZhR78GwhzyFABbYG/1WwQqYgY7Vh96Demvua2jM3+FyRltIMTUH/Kd5xaQvDw2L7jTvkYFeXg==";
+=======
+      sha512 = "1g5x0cixwsfx2qd1wps9ibrlzy0fd9i91dlcwp1vz66hszfddx87pl7sn78360aq5bgs6yq2q08ag47n30yylcq4mh1ds12197s2v6z";
+>>>>>>> nodePackages: meguca: 1.0.7 update
     };
     dependencies = [
       sources."accepts-1.3.5"
@@ -36910,7 +37479,18 @@ in
       })
       sources."ansi-regex-2.1.1"
       sources."ansi-styles-2.2.1"
+<<<<<<< HEAD
       sources."anymatch-2.0.0"
+=======
+      (sources."anymatch-2.0.0" // {
+        dependencies = [
+          sources."is-accessor-descriptor-1.0.0"
+          sources."is-data-descriptor-1.0.0"
+          sources."is-descriptor-1.0.2"
+          sources."is-extendable-1.0.1"
+        ];
+      })
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."arr-diff-4.0.0"
       sources."arr-flatten-1.1.0"
       sources."arr-union-3.1.0"
@@ -36937,7 +37517,16 @@ in
       sources."balanced-match-1.0.0"
       (sources."base-0.11.2" // {
         dependencies = [
+<<<<<<< HEAD
           sources."define-property-1.0.0"
+=======
+          (sources."define-property-1.0.0" // {
+            dependencies = [
+              sources."kind-of-6.0.2"
+            ];
+          })
+          sources."kind-of-3.2.2"
+>>>>>>> nodePackages: meguca: 1.0.7 update
         ];
       })
       sources."base64-arraybuffer-0.1.5"
@@ -36960,8 +37549,14 @@ in
       sources."brace-expansion-1.1.11"
       (sources."braces-2.3.2" // {
         dependencies = [
+<<<<<<< HEAD
           sources."extend-shallow-2.0.1"
           sources."is-extendable-0.1.1"
+=======
+          sources."is-accessor-descriptor-1.0.0"
+          sources."is-data-descriptor-1.0.0"
+          sources."is-descriptor-1.0.2"
+>>>>>>> nodePackages: meguca: 1.0.7 update
         ];
       })
       sources."buffer-more-ints-0.0.2"
@@ -36971,11 +37566,41 @@ in
       sources."callsite-1.0.0"
       sources."caseless-0.12.0"
       sources."chalk-1.1.3"
+<<<<<<< HEAD
       sources."chokidar-2.0.4"
+=======
+      (sources."chokidar-2.0.4" // {
+        dependencies = [
+          sources."define-property-1.0.0"
+          sources."extend-shallow-2.0.1"
+          sources."has-values-0.1.4"
+          (sources."is-accessor-descriptor-0.1.6" // {
+            dependencies = [
+              sources."kind-of-3.2.2"
+            ];
+          })
+          (sources."is-data-descriptor-0.1.4" // {
+            dependencies = [
+              sources."kind-of-3.2.2"
+            ];
+          })
+          sources."is-descriptor-0.1.6"
+          sources."is-extendable-0.1.1"
+          (sources."is-number-3.0.0" // {
+            dependencies = [
+              sources."kind-of-3.2.2"
+            ];
+          })
+          sources."kind-of-3.2.2"
+          sources."source-map-0.5.7"
+        ];
+      })
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."circular-json-0.5.4"
       (sources."class-utils-0.3.6" // {
         dependencies = [
           sources."define-property-0.2.5"
+<<<<<<< HEAD
           (sources."is-accessor-descriptor-0.1.6" // {
             dependencies = [
               sources."kind-of-3.2.2"
@@ -36988,6 +37613,8 @@ in
           })
           sources."is-descriptor-0.1.6"
           sources."kind-of-5.1.0"
+=======
+>>>>>>> nodePackages: meguca: 1.0.7 update
         ];
       })
       sources."co-4.6.0"
@@ -37049,6 +37676,7 @@ in
         dependencies = [
           sources."array-unique-0.2.1"
           sources."braces-0.1.5"
+<<<<<<< HEAD
         ];
       })
       (sources."expand-brackets-2.1.4" // {
@@ -37072,17 +37700,32 @@ in
       })
       (sources."expand-range-0.1.1" // {
         dependencies = [
+=======
+>>>>>>> nodePackages: meguca: 1.0.7 update
           sources."is-number-0.1.1"
           sources."repeat-string-0.2.2"
         ];
       })
+<<<<<<< HEAD
+=======
+      (sources."expand-brackets-2.1.4" // {
+        dependencies = [
+          sources."define-property-0.2.5"
+        ];
+      })
+      sources."expand-range-0.1.1"
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."extend-3.0.1"
       sources."extend-shallow-3.0.2"
       (sources."extglob-2.0.4" // {
         dependencies = [
           sources."define-property-1.0.0"
           sources."extend-shallow-2.0.1"
+<<<<<<< HEAD
           sources."is-extendable-0.1.1"
+=======
+          sources."kind-of-5.1.0"
+>>>>>>> nodePackages: meguca: 1.0.7 update
         ];
       })
       sources."extsprintf-1.3.0"
@@ -37090,6 +37733,7 @@ in
       sources."fast-json-stable-stringify-2.0.0"
       sources."fast-levenshtein-2.0.6"
       sources."file-uri-to-path-1.0.0"
+<<<<<<< HEAD
       (sources."fill-range-4.0.0" // {
         dependencies = [
           sources."extend-shallow-2.0.1"
@@ -37106,6 +37750,11 @@ in
           sources."debug-3.1.0"
         ];
       })
+=======
+      sources."fill-range-4.0.0"
+      sources."finalhandler-1.1.0"
+      sources."follow-redirects-1.5.0"
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."for-in-1.0.2"
       sources."forever-agent-0.6.1"
       sources."form-data-2.3.2"
@@ -37130,6 +37779,17 @@ in
           sources."is-glob-3.1.0"
         ];
       })
+<<<<<<< HEAD
+=======
+      sources."get-value-2.0.6"
+      sources."getpass-0.1.7"
+      sources."glob-7.1.2"
+      (sources."glob-parent-3.1.0" // {
+        dependencies = [
+          sources."is-glob-3.1.0"
+        ];
+      })
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."graceful-fs-4.1.11"
       sources."har-schema-2.0.0"
       sources."har-validator-5.0.3"
@@ -37141,11 +37801,15 @@ in
       })
       sources."has-cors-1.1.0"
       sources."has-value-1.0.0"
+<<<<<<< HEAD
       (sources."has-values-1.0.0" // {
         dependencies = [
           sources."kind-of-4.0.0"
         ];
       })
+=======
+      sources."has-values-1.0.0"
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."hawk-3.1.3"
       sources."hipchat-notifier-1.1.0"
       sources."hoek-2.16.3"
@@ -37180,11 +37844,16 @@ in
       sources."is-glob-4.0.0"
       sources."is-my-ip-valid-1.0.0"
       sources."is-my-json-valid-2.17.2"
+<<<<<<< HEAD
       (sources."is-number-3.0.0" // {
         dependencies = [
           sources."kind-of-3.2.2"
         ];
       })
+=======
+      sources."is-number-4.0.0"
+      sources."is-odd-2.0.0"
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."is-plain-object-2.0.4"
       sources."is-property-1.0.2"
       sources."is-stream-1.1.0"
@@ -37211,12 +37880,16 @@ in
       sources."libqp-1.1.0"
       sources."lodash-4.17.10"
       sources."lodash.debounce-4.0.8"
+<<<<<<< HEAD
       (sources."log4js-2.10.0" // {
         dependencies = [
           sources."debug-3.1.0"
         ];
       })
       (sources."loggly-1.1.1" // {
+=======
+      (sources."log4js-2.9.0" // {
+>>>>>>> nodePackages: meguca: 1.0.7 update
         dependencies = [
           sources."assert-plus-0.2.0"
           sources."aws-sign2-0.6.0"
@@ -37239,7 +37912,26 @@ in
       sources."map-cache-0.2.2"
       sources."map-visit-1.0.0"
       sources."media-typer-0.3.0"
+<<<<<<< HEAD
       sources."micromatch-3.1.10"
+=======
+      (sources."micromatch-3.1.10" // {
+        dependencies = [
+          (sources."is-accessor-descriptor-0.1.6" // {
+            dependencies = [
+              sources."kind-of-3.2.2"
+            ];
+          })
+          (sources."is-data-descriptor-0.1.4" // {
+            dependencies = [
+              sources."kind-of-3.2.2"
+            ];
+          })
+          sources."is-descriptor-0.1.6"
+          sources."is-extendable-0.1.1"
+        ];
+      })
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."mime-1.6.0"
       sources."mime-db-1.33.0"
       sources."mime-types-2.1.18"
@@ -37249,7 +37941,11 @@ in
       sources."mkdirp-0.5.1"
       sources."ms-2.0.0"
       sources."nan-2.10.0"
+<<<<<<< HEAD
       sources."nanomatch-1.2.13"
+=======
+      sources."nanomatch-1.2.9"
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."negotiator-0.6.1"
       sources."netmask-1.0.6"
       sources."node-uuid-1.4.8"
@@ -37267,6 +37963,7 @@ in
       sources."normalize-path-2.1.1"
       sources."oauth-sign-0.8.2"
       sources."object-component-0.0.3"
+<<<<<<< HEAD
       (sources."object-copy-0.1.0" // {
         dependencies = [
           sources."define-property-0.2.5"
@@ -37280,6 +37977,9 @@ in
           sources."kind-of-3.2.2"
         ];
       })
+=======
+      sources."object-copy-0.1.0"
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."object-visit-1.0.1"
       sources."object.pick-1.3.0"
       sources."on-finished-2.3.0"
@@ -37347,17 +38047,38 @@ in
       sources."safer-buffer-2.1.2"
       sources."semver-5.5.0"
       sources."set-immediate-shim-1.0.1"
+<<<<<<< HEAD
       (sources."set-value-2.0.0" // {
         dependencies = [
           sources."extend-shallow-2.0.1"
           sources."is-extendable-0.1.1"
         ];
       })
+=======
+      sources."set-value-2.0.0"
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."setprototypeof-1.1.0"
       sources."slack-node-0.2.0"
       sources."smart-buffer-1.1.15"
       sources."smtp-connection-2.12.0"
       (sources."snapdragon-0.8.2" // {
+<<<<<<< HEAD
+=======
+        dependencies = [
+          (sources."define-property-0.2.5" // {
+            dependencies = [
+              sources."kind-of-5.1.0"
+            ];
+          })
+          sources."extend-shallow-2.0.1"
+          sources."kind-of-4.0.0"
+        ];
+      })
+      sources."snapdragon-node-2.1.1"
+      sources."snapdragon-util-3.0.1"
+      sources."sntp-1.0.9"
+      (sources."socket.io-2.0.4" // {
+>>>>>>> nodePackages: meguca: 1.0.7 update
         dependencies = [
           sources."define-property-0.2.5"
           sources."extend-shallow-2.0.1"
@@ -37402,6 +38123,7 @@ in
       sources."source-map-0.6.1"
       sources."source-map-resolve-0.5.2"
       sources."source-map-url-0.4.0"
+<<<<<<< HEAD
       sources."split-string-3.1.0"
       sources."sshpk-1.14.2"
       (sources."static-extend-0.1.2" // {
@@ -37421,6 +38143,16 @@ in
           sources."kind-of-5.1.0"
         ];
       })
+=======
+      (sources."split-string-3.1.0" // {
+        dependencies = [
+          sources."extend-shallow-3.0.2"
+          sources."is-extendable-1.0.1"
+        ];
+      })
+      sources."sshpk-1.14.2"
+      sources."static-extend-0.1.2"
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."statuses-1.5.0"
       (sources."streamroller-0.7.0" // {
         dependencies = [
@@ -37435,11 +38167,15 @@ in
       sources."timespan-2.3.0"
       sources."tmp-0.0.33"
       sources."to-array-0.1.4"
+<<<<<<< HEAD
       (sources."to-object-path-0.3.0" // {
         dependencies = [
           sources."kind-of-3.2.2"
         ];
       })
+=======
+      sources."to-object-path-0.3.0"
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."to-regex-3.0.2"
       sources."to-regex-range-2.1.1"
       sources."tough-cookie-2.3.4"
@@ -37452,8 +38188,11 @@ in
       sources."underscore-1.7.0"
       (sources."union-value-1.0.0" // {
         dependencies = [
+<<<<<<< HEAD
           sources."extend-shallow-2.0.1"
           sources."is-extendable-0.1.1"
+=======
+>>>>>>> nodePackages: meguca: 1.0.7 update
           sources."set-value-0.4.3"
         ];
       })
@@ -37465,12 +38204,23 @@ in
               sources."isobject-2.1.0"
             ];
           })
+<<<<<<< HEAD
           sources."has-values-0.1.4"
+=======
+>>>>>>> nodePackages: meguca: 1.0.7 update
         ];
       })
       sources."upath-1.1.0"
       sources."urix-0.1.0"
+<<<<<<< HEAD
       sources."use-3.1.0"
+=======
+      (sources."use-3.1.0" // {
+        dependencies = [
+          sources."kind-of-6.0.2"
+        ];
+      })
+>>>>>>> nodePackages: meguca: 1.0.7 update
       (sources."useragent-2.2.1" // {
         dependencies = [
           sources."lru-cache-2.2.4"
@@ -38522,345 +39272,6 @@ in
     production = true;
     bypassCache = false;
   };
-<<<<<<< HEAD
-=======
-  lcov-result-merger = nodeEnv.buildNodePackage {
-    name = "lcov-result-merger";
-    packageName = "lcov-result-merger";
-    version = "3.0.0";
-    src = fetchurl {
-      url = "https://registry.npmjs.org/lcov-result-merger/-/lcov-result-merger-3.0.0.tgz";
-      sha512 = "2l5nw2y7yblpyp45q06dwd1yhrd5np1q1nxm27lx7kjdjrdscry6qp5rsm04v9ccsa31ccmdl9mx4vmrp95zmbbij6p4bdbfvqzv1p9";
-    };
-    dependencies = [
-      sources."append-buffer-1.0.2"
-      sources."balanced-match-1.0.0"
-      sources."brace-expansion-1.1.11"
-      sources."buffer-equal-1.0.0"
-      sources."clone-2.1.2"
-      sources."clone-buffer-1.0.0"
-      sources."clone-stats-1.0.0"
-      sources."cloneable-readable-1.1.2"
-      sources."concat-map-0.0.1"
-      sources."convert-source-map-1.5.1"
-      sources."core-util-is-1.0.2"
-      sources."define-properties-1.1.2"
-      sources."duplexify-3.6.0"
-      sources."end-of-stream-1.4.1"
-      sources."extend-3.0.1"
-      sources."flush-write-stream-1.0.3"
-      sources."foreach-2.0.5"
-      sources."fs-mkdirp-stream-1.0.0"
-      sources."fs.realpath-1.0.0"
-      sources."function-bind-1.1.1"
-      sources."glob-7.1.2"
-      sources."glob-parent-3.1.0"
-      sources."glob-stream-6.1.0"
-      sources."graceful-fs-4.1.11"
-      sources."has-symbols-1.0.0"
-      sources."inflight-1.0.6"
-      sources."inherits-2.0.3"
-      sources."is-absolute-1.0.0"
-      sources."is-buffer-1.1.6"
-      sources."is-extglob-2.1.1"
-      sources."is-glob-3.1.0"
-      sources."is-negated-glob-1.0.0"
-      sources."is-relative-1.0.0"
-      sources."is-unc-path-1.0.0"
-      sources."is-utf8-0.2.1"
-      sources."is-valid-glob-1.0.0"
-      sources."is-windows-1.0.2"
-      sources."isarray-1.0.0"
-      sources."json-stable-stringify-1.0.1"
-      sources."jsonify-0.0.0"
-      sources."lazystream-1.0.0"
-      sources."lead-1.0.0"
-      sources."minimatch-3.0.4"
-      sources."normalize-path-2.1.1"
-      sources."now-and-later-2.0.0"
-      sources."object-keys-1.0.11"
-      sources."object.assign-4.1.0"
-      sources."once-1.4.0"
-      sources."ordered-read-streams-1.0.1"
-      sources."path-dirname-1.0.2"
-      sources."path-is-absolute-1.0.1"
-      sources."process-nextick-args-2.0.0"
-      sources."pump-2.0.1"
-      sources."pumpify-1.5.1"
-      sources."readable-stream-2.3.6"
-      sources."remove-bom-buffer-3.0.0"
-      sources."remove-bom-stream-1.2.0"
-      sources."remove-trailing-separator-1.1.0"
-      sources."replace-ext-1.0.0"
-      sources."resolve-options-1.1.0"
-      sources."safe-buffer-5.1.2"
-      sources."stream-shift-1.0.0"
-      sources."string_decoder-1.1.1"
-      sources."through2-2.0.3"
-      sources."through2-filter-2.0.0"
-      sources."to-absolute-glob-2.0.2"
-      sources."to-through-2.0.0"
-      sources."unc-path-regex-0.1.2"
-      sources."unique-stream-2.2.1"
-      sources."util-deprecate-1.0.2"
-      sources."value-or-function-3.0.0"
-      sources."vinyl-2.1.0"
-      sources."vinyl-fs-3.0.3"
-      sources."vinyl-sourcemap-1.1.0"
-      sources."wrappy-1.0.2"
-      sources."xtend-4.0.1"
-    ];
-    buildInputs = globalBuildInputs;
-    meta = {
-      description = "Merges multiple lcov results into one";
-      homepage = https://github.com/mweibel/lcov-result-merger;
-      license = "MIT";
-    };
-    production = true;
-    bypassCache = false;
-  };
-  livedown = nodeEnv.buildNodePackage {
-    name = "livedown";
-    packageName = "livedown";
-    version = "2.1.1";
-    src = fetchurl {
-      url = "https://registry.npmjs.org/livedown/-/livedown-2.1.1.tgz";
-      sha512 = "3pnrrz3blfy50s64c4wdj9gjl8zv3p72wd0vmrk86qjdd676g9sj4cwywp356r633csg568pczll7pfb6sxpm0x9fvbk4zhwvdpb70b";
-    };
-    dependencies = [
-      sources."accepts-1.3.5"
-      sources."after-0.8.2"
-      sources."ajv-5.5.2"
-      sources."anymatch-1.3.2"
-      sources."argparse-1.0.10"
-      sources."arr-diff-2.0.0"
-      sources."arr-flatten-1.1.0"
-      sources."array-flatten-1.1.1"
-      sources."array-unique-0.2.1"
-      sources."arraybuffer.slice-0.0.7"
-      sources."asn1-0.2.3"
-      sources."assert-plus-1.0.0"
-      sources."async-each-1.0.1"
-      sources."async-limiter-1.0.0"
-      sources."asynckit-0.4.0"
-      sources."aws-sign2-0.7.0"
-      sources."aws4-1.7.0"
-      sources."backo2-1.0.2"
-      sources."balanced-match-1.0.0"
-      sources."base64-arraybuffer-0.1.5"
-      sources."base64id-1.0.0"
-      sources."bcrypt-pbkdf-1.0.1"
-      sources."better-assert-1.0.2"
-      sources."binary-extensions-1.11.0"
-      sources."blob-0.0.4"
-      sources."body-parser-1.18.3"
-      sources."brace-expansion-1.1.11"
-      (sources."braces-1.8.5" // {
-        dependencies = [
-          sources."kind-of-6.0.2"
-        ];
-      })
-      sources."bytes-3.0.0"
-      sources."callsite-1.0.0"
-      sources."caseless-0.12.0"
-      sources."chokidar-1.7.0"
-      sources."co-4.6.0"
-      sources."combined-stream-1.0.6"
-      sources."component-bind-1.0.0"
-      sources."component-emitter-1.2.1"
-      sources."component-inherit-0.0.3"
-      sources."concat-map-0.0.1"
-      sources."content-disposition-0.5.2"
-      sources."content-type-1.0.4"
-      sources."cookie-0.3.1"
-      sources."cookie-signature-1.0.6"
-      sources."core-util-is-1.0.2"
-      sources."dashdash-1.14.1"
-      sources."debug-2.6.9"
-      sources."delayed-stream-1.0.0"
-      sources."depd-1.1.2"
-      sources."destroy-1.0.4"
-      sources."ecc-jsbn-0.1.1"
-      sources."ee-first-1.1.1"
-      sources."emoji-regex-6.1.1"
-      sources."encodeurl-1.0.2"
-      sources."engine.io-3.2.0"
-      sources."engine.io-client-3.2.1"
-      sources."engine.io-parser-2.1.2"
-      sources."entities-1.1.1"
-      sources."escape-html-1.0.3"
-      sources."etag-1.8.1"
-      sources."expand-brackets-0.1.5"
-      sources."expand-range-1.8.2"
-      (sources."express-4.16.3" // {
-        dependencies = [
-          (sources."body-parser-1.18.2" // {
-            dependencies = [
-              sources."setprototypeof-1.0.3"
-            ];
-          })
-          sources."iconv-lite-0.4.19"
-          sources."qs-6.5.1"
-          (sources."raw-body-2.3.2" // {
-            dependencies = [
-              sources."depd-1.1.1"
-              sources."http-errors-1.6.2"
-            ];
-          })
-          sources."safe-buffer-5.1.1"
-          sources."statuses-1.4.0"
-        ];
-      })
-      sources."extend-3.0.1"
-      sources."extglob-0.3.2"
-      sources."extsprintf-1.3.0"
-      sources."fast-deep-equal-1.1.0"
-      sources."fast-json-stable-stringify-2.0.0"
-      sources."filename-regex-2.0.1"
-      sources."fill-range-2.2.4"
-      sources."finalhandler-1.1.1"
-      sources."for-in-1.0.2"
-      sources."for-own-0.1.5"
-      sources."forever-agent-0.6.1"
-      sources."form-data-2.3.2"
-      sources."forwarded-0.1.2"
-      sources."fresh-0.5.2"
-      sources."fsevents-1.2.4"
-      sources."getpass-0.1.7"
-      sources."github-slugger-1.2.0"
-      sources."glob-base-0.3.0"
-      sources."glob-parent-2.0.0"
-      sources."graceful-fs-4.1.11"
-      sources."har-schema-2.0.0"
-      sources."har-validator-5.0.3"
-      sources."has-binary2-1.0.3"
-      sources."has-cors-1.1.0"
-      sources."html-entities-1.2.1"
-      sources."http-errors-1.6.3"
-      sources."http-signature-1.2.0"
-      sources."iconv-lite-0.4.23"
-      sources."indexof-0.0.1"
-      sources."inherits-2.0.3"
-      sources."innertext-1.0.3"
-      sources."ipaddr.js-1.6.0"
-      sources."is-binary-path-1.0.1"
-      sources."is-buffer-1.1.6"
-      sources."is-dotfile-1.0.3"
-      sources."is-equal-shallow-0.1.3"
-      sources."is-extendable-0.1.1"
-      sources."is-extglob-1.0.0"
-      sources."is-glob-2.0.1"
-      sources."is-number-2.1.0"
-      sources."is-posix-bracket-0.1.1"
-      sources."is-primitive-2.0.0"
-      sources."is-typedarray-1.0.0"
-      sources."is-wsl-1.1.0"
-      sources."isarray-1.0.0"
-      sources."isobject-2.1.0"
-      sources."isstream-0.1.2"
-      sources."jsbn-0.1.1"
-      sources."json-schema-0.2.3"
-      sources."json-schema-traverse-0.3.1"
-      sources."json-stringify-safe-5.0.1"
-      sources."jsprim-1.4.1"
-      sources."kind-of-3.2.2"
-      sources."linkify-it-2.0.3"
-      sources."markdown-it-8.4.1"
-      sources."markdown-it-emoji-1.4.0"
-      sources."markdown-it-github-headings-1.1.1"
-      sources."markdown-it-task-checkbox-1.0.6"
-      sources."math-random-1.0.1"
-      sources."mdurl-1.0.1"
-      sources."media-typer-0.3.0"
-      sources."merge-descriptors-1.0.1"
-      sources."methods-1.1.2"
-      sources."micromatch-2.3.11"
-      sources."mime-1.4.1"
-      sources."mime-db-1.33.0"
-      sources."mime-types-2.1.18"
-      sources."minimatch-3.0.4"
-      sources."minimist-1.2.0"
-      sources."ms-2.0.0"
-      sources."nan-2.10.0"
-      sources."negotiator-0.6.1"
-      sources."normalize-path-2.1.1"
-      sources."oauth-sign-0.8.2"
-      sources."object-component-0.0.3"
-      sources."object.omit-2.0.1"
-      sources."on-finished-2.3.0"
-      sources."opn-5.3.0"
-      sources."parse-glob-3.0.4"
-      sources."parseqs-0.0.5"
-      sources."parseuri-0.0.5"
-      sources."parseurl-1.3.2"
-      sources."path-is-absolute-1.0.1"
-      sources."path-to-regexp-0.1.7"
-      sources."performance-now-2.1.0"
-      sources."preserve-0.2.0"
-      sources."process-nextick-args-2.0.0"
-      sources."proxy-addr-2.0.3"
-      sources."punycode-1.4.1"
-      sources."qs-6.5.2"
-      (sources."randomatic-3.0.0" // {
-        dependencies = [
-          sources."is-number-4.0.0"
-        ];
-      })
-      sources."range-parser-1.2.0"
-      sources."raw-body-2.3.3"
-      sources."readable-stream-2.3.6"
-      sources."readdirp-2.1.0"
-      sources."regex-cache-0.4.4"
-      sources."remove-trailing-separator-1.1.0"
-      sources."repeat-element-1.1.2"
-      sources."repeat-string-1.6.1"
-      sources."request-2.87.0"
-      sources."safe-buffer-5.1.2"
-      sources."safer-buffer-2.1.2"
-      sources."send-0.16.2"
-      sources."serve-static-1.13.2"
-      sources."set-immediate-shim-1.0.1"
-      sources."setprototypeof-1.1.0"
-      (sources."socket.io-2.1.1" // {
-        dependencies = [
-          sources."debug-3.1.0"
-          sources."isarray-2.0.1"
-        ];
-      })
-      sources."socket.io-adapter-1.1.1"
-      sources."socket.io-client-2.1.1"
-      sources."socket.io-parser-3.2.0"
-      sources."sprintf-js-1.0.3"
-      sources."sshpk-1.14.2"
-      sources."statuses-1.5.0"
-      sources."string_decoder-1.1.1"
-      sources."to-array-0.1.4"
-      sources."tough-cookie-2.3.4"
-      sources."tunnel-agent-0.6.0"
-      sources."tweetnacl-0.14.5"
-      sources."type-is-1.6.16"
-      sources."uc.micro-1.0.5"
-      sources."ultron-1.1.1"
-      sources."unpipe-1.0.0"
-      sources."util-deprecate-1.0.2"
-      sources."utils-merge-1.0.1"
-      sources."uuid-3.2.1"
-      sources."vary-1.1.2"
-      sources."verror-1.10.0"
-      sources."ws-3.3.3"
-      sources."xmlhttprequest-ssl-1.5.5"
-      sources."yeast-0.1.2"
-    ];
-    buildInputs = globalBuildInputs;
-    meta = {
-      description = "Live Markdown previews for your favourite editor.";
-      homepage = https://github.com/shime/livedown;
-      license = "MIT";
-    };
-    production = true;
-    bypassCache = false;
-  };
->>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
   live-server = nodeEnv.buildNodePackage {
     name = "live-server";
     packageName = "live-server";
@@ -39352,6 +39763,7 @@ in
           sources."through2-2.0.3"
         ];
       })
+<<<<<<< HEAD
       (sources."@gulp-sourcemaps/map-sources-1.0.0" // {
         dependencies = [
           sources."readable-stream-2.3.6"
@@ -39367,6 +39779,10 @@ in
           sources."uglify-js-2.8.29"
         ];
       })
+=======
+      sources."@gulp-sourcemaps/map-sources-1.0.0"
+      sources."accord-0.28.0"
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."acorn-5.7.1"
       sources."ajv-4.11.8"
       (sources."align-text-0.1.4" // {
@@ -39420,6 +39836,7 @@ in
       sources."cache-base-1.0.1"
       sources."camelcase-1.2.1"
 <<<<<<< HEAD
+<<<<<<< HEAD
 =======
 <<<<<<< HEAD
       sources."caniuse-lite-1.0.30000850"
@@ -39427,6 +39844,9 @@ in
       sources."caniuse-lite-1.0.30000851"
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
+=======
+      sources."caniuse-lite-1.0.30000856"
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."caseless-0.12.0"
       sources."center-align-0.1.3"
       sources."chalk-1.1.3"
@@ -39498,6 +39918,7 @@ in
       sources."detect-file-1.0.0"
       sources."detect-newline-2.1.0"
       sources."dom4-2.1.0"
+<<<<<<< HEAD
       (sources."duplexer2-0.0.2" // {
         dependencies = [
           sources."isarray-0.0.1"
@@ -39513,6 +39934,12 @@ in
         ];
       })
       sources."ecc-jsbn-0.1.1"
+=======
+      sources."duplexer2-0.0.2"
+      sources."duplexify-3.6.0"
+      sources."ecc-jsbn-0.1.1"
+      sources."electron-to-chromium-1.3.50"
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."end-of-stream-0.1.5"
       sources."errno-0.1.7"
       sources."es5-ext-0.10.45"
@@ -39641,6 +40068,10 @@ in
           sources."through2-2.0.3"
         ];
       })
+<<<<<<< HEAD
+=======
+      sources."gulp-rename-1.3.0"
+>>>>>>> nodePackages: meguca: 1.0.7 update
       (sources."gulp-sourcemaps-2.6.4" // {
         dependencies = [
           sources."graceful-fs-4.1.11"
@@ -39680,6 +40111,10 @@ in
           sources."readable-stream-2.3.6"
           sources."string_decoder-1.1.1"
           sources."through2-2.0.3"
+<<<<<<< HEAD
+=======
+          sources."uglify-js-3.4.1"
+>>>>>>> nodePackages: meguca: 1.0.7 update
         ];
       })
       (sources."gulp-util-3.0.8" // {
@@ -39824,6 +40259,7 @@ in
       sources."now-and-later-2.0.0"
       sources."oauth-sign-0.8.2"
       sources."object-assign-4.1.1"
+<<<<<<< HEAD
       (sources."object-copy-0.1.0" // {
         dependencies = [
           sources."define-property-0.2.5"
@@ -39837,6 +40273,9 @@ in
           sources."kind-of-3.2.2"
         ];
       })
+=======
+      sources."object-copy-0.1.0"
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."object-keys-1.0.12"
       sources."object-visit-1.0.1"
       sources."object.assign-4.1.0"
@@ -40371,6 +40810,7 @@ in
       sources."balanced-match-1.0.0"
       sources."bcrypt-pbkdf-1.0.1"
       sources."block-stream-0.0.9"
+<<<<<<< HEAD
 <<<<<<< HEAD
       sources."boom-2.10.1"
 =======
@@ -40379,6 +40819,9 @@ in
       sources."boom-2.10.1"
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
+=======
+      sources."boom-2.10.1"
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."brace-expansion-1.1.11"
       sources."caseless-0.12.0"
       sources."co-4.6.0"
@@ -40387,6 +40830,7 @@ in
       sources."concat-map-0.0.1"
       sources."console-control-strings-1.1.0"
       sources."core-util-is-1.0.2"
+<<<<<<< HEAD
 <<<<<<< HEAD
       sources."cryptiles-2.0.5"
       (sources."dashdash-1.14.1" // {
@@ -40397,8 +40841,9 @@ in
 =======
 <<<<<<< HEAD
 =======
+=======
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."cryptiles-2.0.5"
->>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
       sources."dashdash-1.14.1"
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
       sources."delayed-stream-1.0.0"
@@ -40421,6 +40866,7 @@ in
       sources."har-schema-1.0.5"
       sources."har-validator-4.2.1"
       sources."has-unicode-2.0.1"
+<<<<<<< HEAD
 <<<<<<< HEAD
       sources."hawk-3.1.3"
       sources."hoek-2.16.3"
@@ -40434,6 +40880,11 @@ in
       sources."http-signature-1.1.1"
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
+=======
+      sources."hawk-3.1.3"
+      sources."hoek-2.16.3"
+      sources."http-signature-1.1.1"
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."inflight-1.0.6"
       sources."inherits-2.0.3"
       sources."is-fullwidth-code-point-1.0.0"
@@ -40471,6 +40922,7 @@ in
       sources."punycode-1.4.1"
       sources."qs-6.4.0"
       sources."readable-stream-2.3.6"
+<<<<<<< HEAD
 <<<<<<< HEAD
       sources."request-2.81.0"
 =======
@@ -40480,6 +40932,9 @@ in
       sources."request-2.81.0"
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
+=======
+      sources."request-2.81.0"
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."rimraf-2.6.2"
       sources."safe-buffer-5.1.2"
       sources."safer-buffer-2.1.2"
@@ -40487,11 +40942,14 @@ in
       sources."set-blocking-2.0.0"
       sources."signal-exit-3.0.2"
 <<<<<<< HEAD
+<<<<<<< HEAD
 =======
 <<<<<<< HEAD
       sources."sshpk-1.14.2"
 =======
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
+=======
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."sntp-1.0.9"
       (sources."sshpk-1.14.2" // {
         dependencies = [
@@ -40499,9 +40957,12 @@ in
         ];
       })
 <<<<<<< HEAD
+<<<<<<< HEAD
 =======
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
+=======
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."string-width-1.0.2"
       sources."string_decoder-1.1.1"
       sources."stringstream-0.0.6"
@@ -40583,12 +41044,12 @@ in
           sources."yargs-1.3.3"
         ];
       })
-<<<<<<< HEAD
-      sources."big-integer-1.6.30"
-=======
       sources."big-integer-1.6.31"
+<<<<<<< HEAD
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
+=======
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."block-stream-0.0.9"
       sources."body-parser-1.18.2"
       sources."boom-2.10.1"
@@ -40861,10 +41322,17 @@ in
   node-pre-gyp = nodeEnv.buildNodePackage {
     name = "node-pre-gyp";
     packageName = "node-pre-gyp";
+<<<<<<< HEAD
     version = "0.10.2";
     src = fetchurl {
       url = "https://registry.npmjs.org/node-pre-gyp/-/node-pre-gyp-0.10.2.tgz";
       sha512 = "16lql9QTqs6KsB9fl3neWyZm02KxIKdI9FlJjrB0y7eMTP5Nyz+xalwPbOlw3iw7EejllJPmlJSnY711PLD1ug==";
+=======
+    version = "0.10.1";
+    src = fetchurl {
+      url = "https://registry.npmjs.org/node-pre-gyp/-/node-pre-gyp-0.10.1.tgz";
+      sha512 = "354ilrqnamjvp509zxg2liq7483lr9rwynh048dzqqxw5z0dskc9f43p3wjgfmji1lk85idppiw9rqj4jlkypvlxkm0h0vrj45x7s7f";
+>>>>>>> nodePackages: meguca: 1.0.7 update
     };
     dependencies = [
       sources."abbrev-1.1.1"
@@ -40985,9 +41453,13 @@ in
       sources."camelcase-4.1.0"
       sources."capture-stack-trace-1.0.0"
       sources."chalk-2.4.1"
+<<<<<<< HEAD
       sources."chokidar-2.0.4"
       sources."ci-info-1.1.3"
       (sources."class-utils-0.3.6" // {
+=======
+      (sources."chokidar-2.0.4" // {
+>>>>>>> nodePackages: meguca: 1.0.7 update
         dependencies = [
           sources."define-property-0.2.5"
           (sources."is-accessor-descriptor-0.1.6" // {
@@ -41547,7 +42019,14 @@ in
       })
       sources."minimatch-3.0.4"
       sources."minimist-1.2.0"
+<<<<<<< HEAD
       (sources."mkdirp-0.5.1" // {
+=======
+      sources."mkdirp-0.5.1"
+      sources."moment-2.22.2"
+      sources."moment-timezone-0.5.21"
+      (sources."mqtt-2.18.0" // {
+>>>>>>> nodePackages: meguca: 1.0.7 update
         dependencies = [
           sources."minimist-0.0.8"
         ];
@@ -41587,11 +42066,7 @@ in
         ];
       })
       sources."node-red-node-rbe-0.2.3"
-<<<<<<< HEAD
-      sources."node-red-node-twitter-0.1.15"
-=======
       sources."node-red-node-twitter-1.0.1"
->>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
       sources."nodemailer-1.11.0"
       sources."nodemailer-direct-transport-1.1.0"
       sources."nodemailer-smtp-transport-1.1.0"
@@ -41828,6 +42303,7 @@ in
       sources."qs-0.5.1"
       sources."rai-0.1.12"
       sources."range-parser-0.0.4"
+<<<<<<< HEAD
 <<<<<<< HEAD
       (sources."raw-socket-1.6.2" // {
         dependencies = [
@@ -41841,6 +42317,9 @@ in
       sources."raw-socket-1.6.2"
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
+=======
+      sources."raw-socket-1.6.2"
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."redis-0.7.3"
       sources."semver-1.1.0"
       sources."send-0.1.0"
@@ -42751,6 +43230,7 @@ in
       sources."balanced-match-1.0.0"
       sources."base64-js-0.0.8"
       sources."bencode-2.0.0"
+<<<<<<< HEAD
 <<<<<<< HEAD
       sources."big-integer-1.6.32"
       sources."bitfield-0.1.0"
@@ -42768,8 +43248,9 @@ in
 <<<<<<< HEAD
       sources."big-integer-1.6.30"
 =======
+=======
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."big-integer-1.6.31"
->>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
       sources."bitfield-0.1.0"
       sources."bittorrent-dht-6.4.2"
       sources."bittorrent-tracker-7.7.0"
@@ -42797,6 +43278,7 @@ in
       sources."cli-width-2.2.0"
       sources."clivas-0.2.0"
       sources."code-point-at-1.1.0"
+<<<<<<< HEAD
 <<<<<<< HEAD
       sources."color-convert-1.9.2"
       sources."color-name-1.1.1"
@@ -42804,6 +43286,10 @@ in
       sources."color-convert-1.9.1"
       sources."color-name-1.1.3"
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
+=======
+      sources."color-convert-1.9.2"
+      sources."color-name-1.1.1"
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."compact2string-1.4.0"
       sources."concat-map-0.0.1"
       sources."concat-stream-1.6.2"
@@ -42953,8 +43439,12 @@ in
       sources."random-access-storage-1.3.0"
 =======
       sources."random-access-file-2.0.1"
+<<<<<<< HEAD
       sources."random-access-storage-1.2.0"
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
+=======
+      sources."random-access-storage-1.3.0"
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."random-iterate-1.0.1"
       sources."randombytes-2.0.6"
       sources."range-parser-1.2.0"
@@ -43575,6 +44065,7 @@ in
   prettier = nodeEnv.buildNodePackage {
     name = "prettier";
     packageName = "prettier";
+<<<<<<< HEAD
 <<<<<<< HEAD
     version = "1.13.7";
     src = fetchurl {
@@ -43587,12 +44078,17 @@ in
       url = "https://registry.npmjs.org/prettier/-/prettier-1.13.4.tgz";
       sha512 = "325wxdf3kzhwx8wnfz13gnllivgbgsbwqfqmq3pv29gamzzwspajfjwz7iw83fxlzf3nyd038h4qv9y544v5b5fjvsh52n0crkh8svs";
 =======
+=======
+>>>>>>> nodePackages: meguca: 1.0.7 update
     version = "1.13.5";
     src = fetchurl {
       url = "https://registry.npmjs.org/prettier/-/prettier-1.13.5.tgz";
       sha512 = "1zp1phxpbbli50hpbka36wdqkhl4sz765zxb1xzkgmkmfmh1vpbbwcm91pllv4q633wj8v4iipkm09wn7gwvqb0gy8srkybzfcp9kz0";
+<<<<<<< HEAD
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
+=======
+>>>>>>> nodePackages: meguca: 1.0.7 update
     };
     buildInputs = globalBuildInputs;
     meta = {
@@ -43620,7 +44116,26 @@ in
       sources."acorn-5.7.1"
       sources."acorn-dynamic-import-3.0.0"
       sources."acorn-node-1.5.2"
+<<<<<<< HEAD
       sources."anymatch-2.0.0"
+=======
+      (sources."anymatch-2.0.0" // {
+        dependencies = [
+          (sources."is-accessor-descriptor-0.1.6" // {
+            dependencies = [
+              sources."kind-of-3.2.2"
+            ];
+          })
+          (sources."is-data-descriptor-0.1.4" // {
+            dependencies = [
+              sources."kind-of-3.2.2"
+            ];
+          })
+          sources."is-descriptor-0.1.6"
+          sources."is-extendable-0.1.1"
+        ];
+      })
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."arr-diff-4.0.0"
       sources."arr-flatten-1.1.0"
       sources."arr-union-3.1.0"
@@ -43691,7 +44206,18 @@ in
       sources."builtin-status-codes-3.0.0"
       sources."cache-base-1.0.1"
       sources."cached-path-relative-1.0.1"
+<<<<<<< HEAD
       sources."chokidar-2.0.4"
+=======
+      (sources."chokidar-2.0.4" // {
+        dependencies = [
+          sources."is-accessor-descriptor-1.0.0"
+          sources."is-data-descriptor-1.0.0"
+          sources."is-descriptor-1.0.2"
+          sources."is-extendable-1.0.1"
+        ];
+      })
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."cipher-base-1.0.4"
       (sources."class-utils-0.3.6" // {
         dependencies = [
@@ -43804,7 +44330,15 @@ in
       sources."inflight-1.0.6"
       sources."inherits-2.0.3"
       sources."inline-source-map-0.6.2"
+<<<<<<< HEAD
       sources."insert-module-globals-7.2.0"
+=======
+      (sources."insert-module-globals-7.2.0" // {
+        dependencies = [
+          sources."concat-stream-1.6.2"
+        ];
+      })
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."is-accessor-descriptor-1.0.0"
       sources."is-binary-path-1.0.1"
       sources."is-buffer-1.1.6"
@@ -43827,11 +44361,15 @@ in
       sources."jsonify-0.0.0"
       sources."jsonparse-1.3.1"
       sources."kind-of-6.0.2"
+<<<<<<< HEAD
       (sources."labeled-stream-splicer-2.0.1" // {
         dependencies = [
           sources."isarray-2.0.4"
         ];
       })
+=======
+      sources."labeled-stream-splicer-2.0.1"
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."lodash.debounce-4.0.8"
       sources."lodash.memoize-3.0.4"
       sources."map-cache-0.2.2"
@@ -44253,7 +44791,17 @@ in
       sources."ms-2.0.0"
       sources."nan-2.5.1"
       sources."negotiator-0.6.1"
+<<<<<<< HEAD
       sources."net-browserify-alt-1.1.0"
+=======
+      (sources."net-browserify-alt-1.1.0" // {
+        dependencies = [
+          sources."minimist-1.2.0"
+          sources."safe-buffer-5.0.1"
+          sources."tunnel-agent-0.4.3"
+        ];
+      })
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."node-abi-2.4.3"
       sources."node.extend-2.0.0"
       sources."noop-logger-0.1.1"
@@ -44305,11 +44853,15 @@ in
       sources."readable-stream-2.3.6"
       sources."regenerator-runtime-0.11.1"
       sources."repeat-string-1.6.1"
+<<<<<<< HEAD
       (sources."request-2.81.0" // {
         dependencies = [
           sources."qs-6.4.0"
         ];
       })
+=======
+      sources."request-2.81.0"
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."resolve-1.8.1"
       sources."right-align-0.1.3"
       sources."safe-buffer-5.1.1"
@@ -44660,6 +45212,7 @@ in
     name = "serve";
     packageName = "serve";
 <<<<<<< HEAD
+<<<<<<< HEAD
 <<<<<<< HEAD
     version = "9.1.0";
     src = fetchurl {
@@ -44689,15 +45242,26 @@ in
       sha512 = "0cxicqbyqwpvfdsskdggc87mj4y789fv0b469dz3ynl8897dhwwwcc1p5f219c9wha1gxpx9qw61qlgpzk66kffrngvil054fv3laif";
 >>>>>>> nodePackages: meguca: 1.0.5 -> 1.0.7
 >>>>>>> nodePackages: meguca: 1.0.5 -> 1.0.7
+=======
+    version = "9.1.0";
+    src = fetchurl {
+      url = "https://registry.npmjs.org/serve/-/serve-9.1.0.tgz";
+      sha512 = "19r6bg34j5y388i59k3vxqgajv3k74f98pacsnq35w06m8ix8pmp31vzn3pspspjbbqpsq0j5pryqqjmjhn6m4ns06q5ky1hs4xgxg8";
+>>>>>>> nodePackages: meguca: 1.0.7 update
     };
     dependencies = [
       sources."@zeit/schemas-1.2.0"
       sources."ajv-6.5.1"
+<<<<<<< HEAD
 <<<<<<< HEAD
       sources."ansi-align-2.0.0"
       sources."ansi-regex-3.0.0"
 =======
 >>>>>>> nodePackages: meguca: 1.0.5 -> 1.0.7
+=======
+      sources."ansi-align-2.0.0"
+      sources."ansi-regex-3.0.0"
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."ansi-styles-3.2.1"
       sources."arch-2.1.1"
       sources."arg-2.0.0"
@@ -44723,16 +45287,21 @@ in
       sources."execa-0.7.0"
       sources."fast-deep-equal-2.0.1"
       sources."fast-json-stable-stringify-2.0.0"
+<<<<<<< HEAD
       (sources."fast-url-parser-1.1.3" // {
         dependencies = [
           sources."punycode-1.4.1"
         ];
       })
+=======
+      sources."fast-url-parser-1.1.3"
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."get-stream-3.0.0"
       sources."glob-slash-1.0.0"
       sources."glob-slasher-1.0.1"
       sources."has-flag-3.0.0"
       sources."ini-1.3.5"
+<<<<<<< HEAD
 <<<<<<< HEAD
       sources."is-fullwidth-code-point-2.0.0"
       sources."is-stream-1.1.0"
@@ -44743,6 +45312,13 @@ in
       sources."json-schema-traverse-0.4.1"
       sources."lodash-2.4.2"
 >>>>>>> nodePackages: meguca: 1.0.5 -> 1.0.7
+=======
+      sources."is-fullwidth-code-point-2.0.0"
+      sources."is-stream-1.1.0"
+      sources."isexe-2.0.0"
+      sources."json-schema-traverse-0.4.1"
+      sources."lodash-4.17.10"
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."lodash._objecttypes-2.4.1"
       sources."lodash.isobject-2.4.1"
       sources."lru-cache-4.1.3"
@@ -44761,6 +45337,7 @@ in
       sources."registry-auth-token-3.3.2"
       sources."registry-url-3.1.0"
       sources."safe-buffer-5.1.2"
+<<<<<<< HEAD
 <<<<<<< HEAD
       sources."serve-handler-3.2.1"
       sources."shebang-command-1.2.0"
@@ -44771,11 +45348,23 @@ in
       sources."strip-eof-1.0.0"
 =======
       (sources."serve-handler-3.1.1" // {
+=======
+      (sources."serve-handler-3.2.1" // {
+>>>>>>> nodePackages: meguca: 1.0.7 update
         dependencies = [
           sources."punycode-1.4.1"
         ];
       })
+<<<<<<< HEAD
 >>>>>>> nodePackages: meguca: 1.0.5 -> 1.0.7
+=======
+      sources."shebang-command-1.2.0"
+      sources."shebang-regex-1.0.0"
+      sources."signal-exit-3.0.2"
+      sources."string-width-2.1.1"
+      sources."strip-ansi-4.0.0"
+      sources."strip-eof-1.0.0"
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."strip-json-comments-2.0.1"
       sources."supports-color-5.4.0"
       sources."term-size-1.2.0"
@@ -45188,11 +45777,15 @@ in
       sources."path-is-absolute-1.0.1"
       sources."path-to-regexp-0.1.7"
       sources."performance-now-2.1.0"
+<<<<<<< HEAD
       (sources."postcss-6.0.23" // {
         dependencies = [
           sources."source-map-0.6.1"
         ];
       })
+=======
+      sources."postcss-6.0.23"
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."process-nextick-args-2.0.0"
       sources."proxy-addr-1.1.5"
       sources."punycode-1.4.1"
@@ -45929,7 +46522,11 @@ in
     version = "2.9.2";
     src = fetchurl {
       url = "https://registry.npmjs.org/typescript/-/typescript-2.9.2.tgz";
+<<<<<<< HEAD
       sha512 = "Gr4p6nFNaoufRIY4NMdpQRNmgxVIGMs4Fcu/ujdYk3nAZqk7supzBE9idmvfZIlH/Cuj//dvi+019qEue9lV0w==";
+=======
+      sha512 = "39mbnbv5shzcdgdidpzgzx35gy4g2b4vxmpcqjg0irymcivm5kc0yckb0vvmgyb2lwcn6282n1nc4s1d73k8f468jgqnsjdf7m2kghs";
+>>>>>>> nodePackages: meguca: 1.0.7 update
     };
     buildInputs = globalBuildInputs;
     meta = {
@@ -46124,7 +46721,15 @@ in
       sources."tough-cookie-2.4.3"
       sources."typedarray-0.0.6"
       sources."typescript-2.9.2"
+<<<<<<< HEAD
       sources."typings-core-2.3.3"
+=======
+      (sources."typings-core-2.3.3" // {
+        dependencies = [
+          sources."minimist-0.0.8"
+        ];
+      })
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."unc-path-regex-0.1.2"
       sources."unique-string-1.0.0"
       sources."unzip-response-2.0.1"
@@ -46160,10 +46765,17 @@ in
   uglify-js = nodeEnv.buildNodePackage {
     name = "uglify-js";
     packageName = "uglify-js";
+<<<<<<< HEAD
     version = "3.4.2";
     src = fetchurl {
       url = "https://registry.npmjs.org/uglify-js/-/uglify-js-3.4.2.tgz";
       sha512 = "/kVQDzwiE9Vy7Y63eMkMozF4jIt0C2+xHctF9YpqNWdE/NLOuMurshkpoYGUlAbeYhACPv0HJPIHJul0Ak4/uw==";
+=======
+    version = "3.4.1";
+    src = fetchurl {
+      url = "https://registry.npmjs.org/uglify-js/-/uglify-js-3.4.1.tgz";
+      sha512 = "2hafajm9v9l1if7nqn9kwngd1yrrra3m9hgbjpx4wffqh9a589cwid6bx18l9pfj7cwf90hlk2nim0akl9dvhww5ddc1zg4fsiq4dr1";
+>>>>>>> nodePackages: meguca: 1.0.7 update
     };
     dependencies = [
       sources."commander-2.15.1"
@@ -46181,6 +46793,7 @@ in
   ungit = nodeEnv.buildNodePackage {
     name = "ungit";
     packageName = "ungit";
+<<<<<<< HEAD
 <<<<<<< HEAD
     version = "1.4.26";
     src = fetchurl {
@@ -46199,6 +46812,12 @@ in
       sha512 = "2f8fb42a03zpqd715d09k2g39zwb8xwq7qjh6zrw543kn3g66mq0s8civhv9b4frai8phpqdxlhyd7dbvw4ykhbyfmfq3x220svvvxf";
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
+=======
+    version = "1.4.26";
+    src = fetchurl {
+      url = "https://registry.npmjs.org/ungit/-/ungit-1.4.26.tgz";
+      sha512 = "3d8n9rkc9lzqlhnqb6qvckax49zp4kaz84d4ay1y5ihg7ylb1cwh5cm1d4w1pkfxdq7gydm3l52nan91s3hnmf2hn8zzsp2pjpm43c4";
+>>>>>>> nodePackages: meguca: 1.0.7 update
     };
     dependencies = [
       sources."abbrev-1.1.1"
@@ -47101,6 +47720,7 @@ in
   webpack = nodeEnv.buildNodePackage {
     name = "webpack";
     packageName = "webpack";
+<<<<<<< HEAD
 <<<<<<< HEAD
     version = "4.13.0";
 =======
@@ -47133,6 +47753,8 @@ in
       sources."@webassemblyjs/wast-parser-1.5.10"
       sources."@webassemblyjs/wast-printer-1.5.10"
 =======
+=======
+>>>>>>> nodePackages: meguca: 1.0.7 update
     version = "4.12.0";
     src = fetchurl {
       url = "https://registry.npmjs.org/webpack/-/webpack-4.12.0.tgz";
@@ -47158,12 +47780,16 @@ in
       sources."@webassemblyjs/wasm-parser-1.5.12"
       sources."@webassemblyjs/wast-parser-1.5.12"
       sources."@webassemblyjs/wast-printer-1.5.12"
+<<<<<<< HEAD
 <<<<<<< HEAD
       sources."acorn-5.7.1"
 =======
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
       sources."acorn-5.6.2"
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
+=======
+      sources."acorn-5.7.1"
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."acorn-dynamic-import-3.0.0"
       sources."ajv-6.5.1"
       sources."ajv-keywords-3.2.0"
@@ -47323,7 +47949,13 @@ in
       })
       sources."graceful-fs-4.1.11"
       sources."has-value-1.0.0"
+<<<<<<< HEAD
       (sources."has-values-1.0.0" // {
+=======
+      sources."has-values-1.0.0"
+      sources."hash-base-3.0.4"
+      (sources."hash.js-1.1.4" // {
+>>>>>>> nodePackages: meguca: 1.0.7 update
         dependencies = [
           sources."kind-of-4.0.0"
         ];
@@ -47356,6 +47988,7 @@ in
       sources."isarray-1.0.0"
       sources."isobject-3.0.1"
       sources."json-parse-better-errors-1.0.2"
+<<<<<<< HEAD
 <<<<<<< HEAD
       sources."json-schema-traverse-0.4.1"
 =======
@@ -47365,6 +47998,9 @@ in
       sources."json-schema-traverse-0.4.1"
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
+=======
+      sources."json-schema-traverse-0.4.1"
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."json5-0.5.1"
       sources."kind-of-6.0.2"
       sources."leb-0.3.0"
@@ -47540,6 +48176,7 @@ in
       })
       sources."to-regex-3.0.2"
       sources."to-regex-range-2.1.1"
+<<<<<<< HEAD
 <<<<<<< HEAD
       sources."tslib-1.9.3"
 =======
@@ -47553,6 +48190,13 @@ in
         ];
       })
       (sources."uglifyjs-webpack-plugin-1.2.7" // {
+=======
+      sources."tslib-1.9.3"
+      sources."tty-browserify-0.0.0"
+      sources."typedarray-0.0.6"
+      sources."uglify-es-3.3.10"
+      (sources."uglifyjs-webpack-plugin-1.2.6" // {
+>>>>>>> nodePackages: meguca: 1.0.7 update
         dependencies = [
           sources."source-map-0.6.1"
         ];
@@ -47943,6 +48587,7 @@ in
     dependencies = [
       sources."@cliqz-oss/firefox-client-0.3.1"
       sources."@cliqz-oss/node-firefox-connect-1.2.1"
+<<<<<<< HEAD
 <<<<<<< HEAD
       sources."@types/node-10.5.0"
 =======
@@ -47952,6 +48597,9 @@ in
       sources."@types/node-10.3.2"
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
+=======
+      sources."@types/node-10.3.5"
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."JSONSelect-0.2.1"
       sources."abbrev-1.1.1"
       sources."acorn-5.7.1"
@@ -47966,6 +48614,28 @@ in
       (sources."addons-linter-1.0.0" // {
         dependencies = [
           sources."decamelize-1.2.0"
+<<<<<<< HEAD
+=======
+          sources."domelementtype-1.1.3"
+          sources."es6-promise-4.2.4"
+          sources."fast-deep-equal-1.1.0"
+          sources."figures-1.7.0"
+          sources."for-in-0.1.8"
+          sources."globals-11.7.0"
+          sources."inquirer-0.12.0"
+          sources."is-fullwidth-code-point-1.0.0"
+          sources."isarray-0.0.1"
+          sources."mute-stream-0.0.5"
+          sources."onetime-1.1.0"
+          sources."pify-3.0.0"
+          sources."pluralize-1.2.1"
+          sources."progress-1.1.8"
+          sources."punycode-1.4.1"
+          sources."restore-cursor-1.0.1"
+          sources."run-async-0.1.0"
+          sources."rx-lite-3.1.2"
+          sources."slice-ansi-0.0.4"
+>>>>>>> nodePackages: meguca: 1.0.7 update
           sources."source-map-0.6.1"
           sources."source-map-support-0.5.6"
           sources."yargs-11.0.0"
@@ -48088,8 +48758,25 @@ in
       sources."character-entities-legacy-1.1.2"
       sources."character-reference-invalid-1.1.2"
       sources."chardet-0.4.2"
+<<<<<<< HEAD
       sources."cheerio-1.0.0-rc.2"
       sources."chokidar-2.0.4"
+=======
+      (sources."cheerio-1.0.0-rc.2" // {
+        dependencies = [
+          sources."domelementtype-1.3.0"
+        ];
+      })
+      (sources."chokidar-2.0.4" // {
+        dependencies = [
+          sources."is-accessor-descriptor-1.0.0"
+          sources."is-data-descriptor-1.0.0"
+          sources."is-descriptor-1.0.2"
+          sources."is-extendable-0.1.1"
+          sources."kind-of-3.2.2"
+        ];
+      })
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."circular-json-0.3.3"
       (sources."class-utils-0.3.6" // {
         dependencies = [
@@ -48857,7 +49544,11 @@ in
       })
       sources."snapdragon-util-3.0.1"
       sources."sntp-2.1.0"
+<<<<<<< HEAD
       (sources."snyk-1.87.0" // {
+=======
+      (sources."snyk-1.83.0" // {
+>>>>>>> nodePackages: meguca: 1.0.7 update
         dependencies = [
           sources."ansi-styles-3.2.1"
           sources."chalk-2.4.1"
@@ -48913,11 +49604,15 @@ in
       })
       sources."snyk-sbt-plugin-1.3.0"
       sources."snyk-tree-1.0.0"
+<<<<<<< HEAD
       (sources."snyk-try-require-1.3.1" // {
         dependencies = [
           sources."debug-3.1.0"
         ];
       })
+=======
+      sources."snyk-try-require-1.3.1"
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."socks-1.1.10"
       sources."socks-proxy-agent-3.0.1"
       sources."source-map-0.5.7"
@@ -49308,7 +50003,10 @@ in
         ];
       })
       sources."ecc-jsbn-0.1.1"
+<<<<<<< HEAD
       sources."env-paths-1.0.0"
+=======
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."error-ex-1.3.2"
       sources."escape-string-regexp-1.0.5"
       (sources."execa-0.6.3" // {
@@ -49867,7 +50565,15 @@ in
           sources."supports-color-3.2.3"
         ];
       })
+<<<<<<< HEAD
       sources."yeoman-doctor-3.0.1"
+=======
+      (sources."yeoman-doctor-2.1.0" // {
+        dependencies = [
+          sources."onetime-1.1.0"
+        ];
+      })
+>>>>>>> nodePackages: meguca: 1.0.7 update
       (sources."yeoman-environment-2.3.0" // {
         dependencies = [
           sources."chardet-0.4.2"
diff --git a/pkgs/development/node-packages/node-packages-v8.nix b/pkgs/development/node-packages/node-packages-v8.nix
index f85a62492a20..186009f79a41 100644
--- a/pkgs/development/node-packages/node-packages-v8.nix
+++ b/pkgs/development/node-packages/node-packages-v8.nix
@@ -49,6 +49,7 @@ let
         sha1 = "cbc4b9a68981bf0b501ccd06a9058acd65309bf7";
       };
     };
+<<<<<<< HEAD
 <<<<<<< HEAD
     "@types/node-10.5.0" = {
 =======
@@ -75,6 +76,15 @@ let
         sha512 = "3w50bh9i0rl27vnrn4mmwjphccfaybj74ydfymjmq46p8dfllfwm37lgxqjrx0mp6hrdia5hllbwnpsx2a4wwwck9hh9dkp798c9mzl";
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
+=======
+    "@types/node-10.3.5" = {
+      name = "_at_types_slash_node";
+      packageName = "@types/node";
+      version = "10.3.5";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/@types/node/-/node-10.3.5.tgz";
+        sha512 = "239crslw8yfvmbk5ibh5sh4fhf97j5kls7qgnacm818j6a067ywdiaab0ridjiqm1f1r5nbdip2i1ryjzfn96h6jyh3pp8qvmj70m7a";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "@types/superagent-3.5.6" = {
@@ -708,10 +718,13 @@ let
       };
     };
 <<<<<<< HEAD
+<<<<<<< HEAD
 =======
 <<<<<<< HEAD
 =======
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
+=======
+>>>>>>> nodePackages: meguca: 1.0.7 update
     "boom-2.10.1" = {
       name = "boom";
       packageName = "boom";
@@ -722,9 +735,12 @@ let
       };
     };
 <<<<<<< HEAD
+<<<<<<< HEAD
 =======
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
+=======
+>>>>>>> nodePackages: meguca: 1.0.7 update
     "boxen-1.3.0" = {
       name = "boxen";
       packageName = "boxen";
@@ -1019,7 +1035,11 @@ let
       version = "2.0.4";
       src = fetchurl {
         url = "https://registry.npmjs.org/chokidar/-/chokidar-2.0.4.tgz";
+<<<<<<< HEAD
         sha512 = "z9n7yt9rOvIJrMhvDtDictKrkFHeihkNl6uWMmZlmL6tJtX9Cs+87oK+teBx+JIgzvbX3yZHT3eF8vpbDxHJXQ==";
+=======
+        sha512 = "1fwj48gbgxg51bp9x3jdpypyv7214pqf7hbbgl2xsycy2pxslkavglqcmk355mbjw6ik2nya68aplkjwb80wvy8mh4z4fkbvz5gpnfg";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "chownr-1.0.1" = {
@@ -1253,7 +1273,11 @@ let
       version = "1.9.2";
       src = fetchurl {
         url = "https://registry.npmjs.org/color-convert/-/color-convert-1.9.2.tgz";
+<<<<<<< HEAD
         sha512 = "3NUJZdhMhcdPn8vJ9v2UQJoH0qqoGUkYTgFEPZaPjEtwmmKUfNV46zZmgB2M5M4DCEQHMaCfWHCxiBflLm04Tg==";
+=======
+        sha512 = "173hv9fwlbqicbhb2gs0c878h407kp4ihfq0rinxdwdaz4lcad70jwciyb3si019qc4j6d8mb90g6j0jkyzdjfbkx7wg1acv1jhkmfw";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "color-name-1.1.1" = {
@@ -1518,10 +1542,13 @@ let
       };
     };
 <<<<<<< HEAD
+<<<<<<< HEAD
 =======
 <<<<<<< HEAD
 =======
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
+=======
+>>>>>>> nodePackages: meguca: 1.0.7 update
     "cryptiles-2.0.5" = {
       name = "cryptiles";
       packageName = "cryptiles";
@@ -1532,9 +1559,12 @@ let
       };
     };
 <<<<<<< HEAD
+<<<<<<< HEAD
 =======
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
+=======
+>>>>>>> nodePackages: meguca: 1.0.7 update
     "crypto-random-string-1.0.0" = {
       name = "crypto-random-string";
       packageName = "crypto-random-string";
@@ -1613,7 +1643,11 @@ let
       version = "3.0.1";
       src = fetchurl {
         url = "https://registry.npmjs.org/dat-dns/-/dat-dns-3.0.1.tgz";
+<<<<<<< HEAD
         sha512 = "OBolbMJNk7Uknw8po7Yv4XGNewH6VbuPQNrcf57EwtvgR8ScNUBDporU+DiCXYh2F7GwOcsCyVkSb++guR+OoA==";
+=======
+        sha512 = "2h8w7xrl3pny4jrr41cnfdhn4bpd22xh8wgim4alr1l0dcwqi3y1ny2qjg7zp6s827vnmgs05xqswg15yva6a8gkwjbb4sdq9n2a6iq";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "dat-doctor-1.4.0" = {
@@ -1667,7 +1701,11 @@ let
       version = "2.2.0";
       src = fetchurl {
         url = "https://registry.npmjs.org/dat-link-resolve/-/dat-link-resolve-2.2.0.tgz";
+<<<<<<< HEAD
         sha512 = "cu6Fwapm34myc5um6jdQBrtDkjx28oVkOVHbaV4YNLdxrRqUm+FlWuIqFk7zaCZDoZg5TMlCG1SF0j3AFbiOYA==";
+=======
+        sha512 = "1h8xf0mq0yx51al3d1cjk1rk2hl69k8yd71cap2b9jy36wl3anp3drl31g6knsi75j8bwkn7j947fq6a0vym9lvffr8kpv6mb0qbvkj";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "dat-log-1.1.1" = {
@@ -2504,7 +2542,11 @@ let
       version = "2.1.0";
       src = fetchurl {
         url = "https://registry.npmjs.org/filenamify/-/filenamify-2.1.0.tgz";
+<<<<<<< HEAD
         sha512 = "ICw7NTT6RsDp2rnYKVd8Fu4cr6ITzGy3+u4vUujPkabyaz+03F24NWEX7fs5fp+kBonlaqPH8fAO2NM+SXt/JA==";
+=======
+        sha512 = "0j7yys97v9xh3phy73s6sp5i43a97vy77xys5v16nw5vp5l7xmz59lirzl54bzfzavnrk0klapirvhngibjkn5rvblw0ips6hsknb10";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "fill-range-2.2.4" = {
@@ -3075,10 +3117,13 @@ let
       };
     };
 <<<<<<< HEAD
+<<<<<<< HEAD
 =======
 <<<<<<< HEAD
 =======
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
+=======
+>>>>>>> nodePackages: meguca: 1.0.7 update
     "hawk-3.1.3" = {
       name = "hawk";
       packageName = "hawk";
@@ -3089,9 +3134,12 @@ let
       };
     };
 <<<<<<< HEAD
+<<<<<<< HEAD
 =======
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
+=======
+>>>>>>> nodePackages: meguca: 1.0.7 update
     "he-1.1.1" = {
       name = "he";
       packageName = "he";
@@ -3102,10 +3150,13 @@ let
       };
     };
 <<<<<<< HEAD
+<<<<<<< HEAD
 =======
 <<<<<<< HEAD
 =======
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
+=======
+>>>>>>> nodePackages: meguca: 1.0.7 update
     "hoek-2.16.3" = {
       name = "hoek";
       packageName = "hoek";
@@ -3116,9 +3167,12 @@ let
       };
     };
 <<<<<<< HEAD
+<<<<<<< HEAD
 =======
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
+=======
+>>>>>>> nodePackages: meguca: 1.0.7 update
     "http-errors-1.6.3" = {
       name = "http-errors";
       packageName = "http-errors";
@@ -3155,6 +3209,7 @@ let
         sha1 = "9aecd925114772f3d95b65a60abb8f7c18fbace1";
       };
     };
+<<<<<<< HEAD
     "hypercore-6.17.1" = {
       name = "hypercore";
       packageName = "hypercore";
@@ -3171,6 +3226,15 @@ let
       src = fetchurl {
         url = "https://registry.npmjs.org/hypercore-crypto/-/hypercore-crypto-1.0.0.tgz";
         sha512 = "xFwOnNlOt8L+SovC7dTNchKaNYJb5l8rKZZwpWQnCme1r7CU4Hlhp1RDqPES6b0OpS7DkTo9iU0GltQGkpsjMw==";
+=======
+    "hypercore-6.16.0" = {
+      name = "hypercore";
+      packageName = "hypercore";
+      version = "6.16.0";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/hypercore/-/hypercore-6.16.0.tgz";
+        sha512 = "15d7rbcm182fhq2z27vlg7mz3fvs8qjzw6s3vnm7pmvs46pz33qdm2rqs78nr5lw0wkhglyw7h2izj1l4sa3g8khww8syvdqk4mdbdh";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "hypercore-protocol-6.6.4" = {
@@ -3188,7 +3252,11 @@ let
       version = "9.14.0";
       src = fetchurl {
         url = "https://registry.npmjs.org/hyperdrive/-/hyperdrive-9.14.0.tgz";
+<<<<<<< HEAD
         sha512 = "LTgbsJ+9ZrdQfLaXXc01kQMttaicHhSOtUM3v/k7ORwXJziqQ2eMQ80+8Tfg67ja+w6zrdl5HYOK+mnlwQpCww==";
+=======
+        sha512 = "31l42n1wmlzm2l33mwxkbdk1vxxmf7bw0vz2gnd8f66fhxa70kif71r7gwvyds3nn7187lwm2sjs0wi6p6mv5xngi8bfrmxkyq1nf1d";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "hyperdrive-http-4.2.2" = {
@@ -5757,7 +5825,11 @@ let
       version = "1.3.0";
       src = fetchurl {
         url = "https://registry.npmjs.org/random-access-storage/-/random-access-storage-1.3.0.tgz";
+<<<<<<< HEAD
         sha512 = "pdS9Mcb9TB7oICypPRALlheaSuszuAKmLVEPKJMuYor7R/zDuHh5ALuQoS+ox31XRwQUL+tDwWH2GPdyspwelA==";
+=======
+        sha512 = "2a1x75jfbviixk1q51ynbql0i3mfzf7m0ps345v01wpif63zi3zp2k25s9jh3si5nk05f1kxd59l5wn1c83va9c43l1wk7xqqqvvm55";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "randomatic-3.0.0" = {
@@ -5958,6 +6030,7 @@ let
         sha1 = "8dcae470e1c88abc2d600fff4a776286da75e637";
       };
     };
+<<<<<<< HEAD
 <<<<<<< HEAD
     "request-2.81.0" = {
       name = "request";
@@ -5977,6 +6050,8 @@ let
       version = "2.87.0";
       src = fetchurl {
 =======
+=======
+>>>>>>> nodePackages: meguca: 1.0.7 update
     "request-2.81.0" = {
       name = "request";
       packageName = "request";
@@ -5991,7 +6066,6 @@ let
       packageName = "request";
       version = "2.87.0";
       src = fetchurl {
->>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
         url = "https://registry.npmjs.org/request/-/request-2.87.0.tgz";
         sha512 = "fcogkm7Az5bsS6Sl0sibkbhcKsnyon/jV1kF3ajGmF0c8HrttdKTPRT9hieOaQHA5HEq6r8OyWOo/o781C1tNw==";
       };
@@ -6128,7 +6202,11 @@ let
       version = "6.2.1";
       src = fetchurl {
         url = "https://registry.npmjs.org/rxjs/-/rxjs-6.2.1.tgz";
+<<<<<<< HEAD
         sha512 = "OwMxHxmnmHTUpgO+V7dZChf3Tixf4ih95cmXjzzadULziVl/FKhHScGLj4goEw9weePVOH2Q0+GcCBUhKCZc/g==";
+=======
+        sha512 = "3z5q9i844ahi771sf87sf6mwdwp03qk5248z2y1953sh53zb64z6hkmv8y8z5y9wmyjiqjz5i7gf5qab6vmggh3lva7965734gk20rv";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "safe-buffer-5.1.2" = {
@@ -6428,8 +6506,6 @@ let
         sha1 = "6541184cc90aeea6c6e7b35e2659082443c66198";
       };
     };
-<<<<<<< HEAD
-=======
     "sntp-1.0.9" = {
       name = "sntp";
       packageName = "sntp";
@@ -6439,7 +6515,6 @@ let
         sha1 = "6541184cc90aeea6c6e7b35e2659082443c66198";
       };
     };
->>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
     "sodium-javascript-0.5.5" = {
       name = "sodium-javascript";
       packageName = "sodium-javascript";
@@ -6554,7 +6629,11 @@ let
       version = "1.1.0";
       src = fetchurl {
         url = "https://registry.npmjs.org/speedometer/-/speedometer-1.1.0.tgz";
+<<<<<<< HEAD
         sha512 = "z/wAiTESw2XVPssY2XRcme4niTc4S5FkkJ4gknudtVoc33Zil8TdTxHy5torRcgqMqksJV2Yz8HQcvtbsnw0mQ==";
+=======
+        sha512 = "2ck8z5jbgxp5l61ryc5s99cm4r2mj255gdfdwhi9zfw95v2fvgiqnmmkmxr484yj1j92jrq6y4jgvlrbisdj66b7vanbhqj664h1z6g";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "split-0.3.3" = {
@@ -7202,7 +7281,11 @@ let
       version = "1.9.3";
       src = fetchurl {
         url = "https://registry.npmjs.org/tslib/-/tslib-1.9.3.tgz";
+<<<<<<< HEAD
         sha512 = "4krF8scpejhaOgqzBEcGM7yDIEfi0/8+8zDRZhNZZ2kjmHJ4hv3zCbQWxoJGz1iw5U0Jl0nma13xzHXcncMavQ==";
+=======
+        sha512 = "2yimhwxviswrwaxdgk4k5q99pjv0n6g8s1cc5ml17rzv1kqfac26sb7b49ndl9hyczgzlz28wh87g1k0r3h9cqa79d3hyi9qzrcajp2";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "ttl-1.3.1" = {
@@ -7557,7 +7640,11 @@ let
       version = "10.4.0";
       src = fetchurl {
         url = "https://registry.npmjs.org/validator/-/validator-10.4.0.tgz";
+<<<<<<< HEAD
         sha512 = "Q/wBy3LB1uOyssgNlXSRmaf22NxjvDNZM2MtIQ4jaEOAB61xsh1TQxsq1CgzUMBV1lDrVMogIh8GjG1DYW0zLg==";
+=======
+        sha512 = "0p36vb18dnqq1hz48hclm7ba3b5bh2h6cld8ahv8d9ivckiml3q0hv84c722bb36dck7g33vkcgd9wrj5s9a3f8narf7mn1fb5h3z23";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "variable-diff-1.1.0" = {
@@ -7749,6 +7836,7 @@ let
         sha512 = "g1DFmZ5JJ9Qzvt4dMw6m9IydqoCSP381ucU5zm46Owbk3bwmqAr8eEJirOPc7PrXRn45drzOpAyDp8jsnoyXyw==";
       };
     };
+<<<<<<< HEAD
     "xstream-11.7.0" = {
       name = "xstream";
       packageName = "xstream";
@@ -7756,6 +7844,15 @@ let
       src = fetchurl {
         url = "https://registry.npmjs.org/xstream/-/xstream-11.7.0.tgz";
         sha512 = "wO3TXiQd2/1UZNVsixDIcQgAN6TU4sGH7qIXvs1CRp1kgtkpU8YTfyKt/z/Z1psqcGnR0cJJxHaCnBxtktLx9w==";
+=======
+    "xstream-11.6.0" = {
+      name = "xstream";
+      packageName = "xstream";
+      version = "11.6.0";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/xstream/-/xstream-11.6.0.tgz";
+        sha512 = "2ywbymzqjiy7w59kp58cmlaqzzbig0h9r5mjiyc5a5i89rv83cq19ff26123za0blip6dq591hmz7vb7yc42bkwiqlc57za4k4hjl82";
+>>>>>>> nodePackages: meguca: 1.0.7 update
       };
     };
     "xtend-4.0.1" = {
@@ -7880,12 +7977,16 @@ in
           sources."chalk-1.1.3"
         ];
       })
+<<<<<<< HEAD
 <<<<<<< HEAD
       sources."@types/node-10.3.1"
 =======
       sources."@types/node-10.3.2"
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
+=======
+      sources."@types/node-10.3.5"
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."@types/superagent-3.5.6"
       sources."ansi-escapes-3.1.0"
       sources."ansi-regex-2.1.1"
@@ -8000,7 +8101,11 @@ in
         ];
       })
       sources."which-1.3.1"
+<<<<<<< HEAD
       sources."xstream-11.7.0"
+=======
+      sources."xstream-11.6.0"
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."yallist-2.1.2"
     ];
     buildInputs = globalBuildInputs;
@@ -8107,6 +8212,16 @@ in
       (sources."dat-json-1.0.2" // {
         dependencies = [
           sources."dat-encoding-4.0.2"
+<<<<<<< HEAD
+=======
+          sources."debug-2.6.9"
+        ];
+      })
+      sources."dat-link-resolve-2.2.0"
+      (sources."dat-log-1.1.1" // {
+        dependencies = [
+          sources."process-nextick-args-1.0.7"
+>>>>>>> nodePackages: meguca: 1.0.7 update
         ];
       })
       sources."dat-link-resolve-2.2.0"
@@ -8196,6 +8311,7 @@ in
       sources."has-flag-3.0.0"
       sources."http-methods-0.1.0"
       sources."http-signature-1.2.0"
+<<<<<<< HEAD
       (sources."hypercore-6.17.1" // {
         dependencies = [
           sources."process-nextick-args-1.0.7"
@@ -8204,12 +8320,20 @@ in
       })
       sources."hypercore-crypto-1.0.0"
       (sources."hypercore-protocol-6.6.4" // {
+=======
+      (sources."hypercore-6.16.0" // {
+>>>>>>> nodePackages: meguca: 1.0.7 update
         dependencies = [
           sources."varint-5.0.0"
         ];
       })
+<<<<<<< HEAD
       sources."hyperdrive-9.14.0"
       (sources."hyperdrive-http-4.2.2" // {
+=======
+      sources."hypercore-protocol-6.6.4"
+      (sources."hyperdrive-9.14.0" // {
+>>>>>>> nodePackages: meguca: 1.0.7 update
         dependencies = [
           sources."pump-1.0.3"
         ];
@@ -8320,11 +8444,15 @@ in
       sources."punycode-1.4.1"
       sources."qs-6.5.2"
       sources."random-access-file-2.0.1"
+<<<<<<< HEAD
       (sources."random-access-memory-2.4.0" // {
         dependencies = [
           sources."process-nextick-args-1.0.7"
         ];
       })
+=======
+      sources."random-access-memory-2.4.0"
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."random-access-storage-1.3.0"
       (sources."randomatic-3.0.0" // {
         dependencies = [
@@ -8554,6 +8682,7 @@ in
       sources."balanced-match-1.0.0"
       sources."bcrypt-pbkdf-1.0.1"
       sources."block-stream-0.0.9"
+<<<<<<< HEAD
 <<<<<<< HEAD
       sources."boom-2.10.1"
 =======
@@ -8562,6 +8691,9 @@ in
       sources."boom-2.10.1"
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
+=======
+      sources."boom-2.10.1"
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."brace-expansion-1.1.11"
       sources."caseless-0.12.0"
       sources."co-4.6.0"
@@ -8570,6 +8702,7 @@ in
       sources."concat-map-0.0.1"
       sources."console-control-strings-1.1.0"
       sources."core-util-is-1.0.2"
+<<<<<<< HEAD
 <<<<<<< HEAD
       sources."cryptiles-2.0.5"
       (sources."dashdash-1.14.1" // {
@@ -8580,8 +8713,9 @@ in
 =======
 <<<<<<< HEAD
 =======
+=======
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."cryptiles-2.0.5"
->>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
       sources."dashdash-1.14.1"
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
       sources."delayed-stream-1.0.0"
@@ -8604,6 +8738,7 @@ in
       sources."har-schema-1.0.5"
       sources."har-validator-4.2.1"
       sources."has-unicode-2.0.1"
+<<<<<<< HEAD
 <<<<<<< HEAD
       sources."hawk-3.1.3"
       sources."hoek-2.16.3"
@@ -8617,6 +8752,11 @@ in
       sources."http-signature-1.1.1"
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
+=======
+      sources."hawk-3.1.3"
+      sources."hoek-2.16.3"
+      sources."http-signature-1.1.1"
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."inflight-1.0.6"
       sources."inherits-2.0.3"
       sources."is-fullwidth-code-point-1.0.0"
@@ -8654,6 +8794,7 @@ in
       sources."punycode-1.4.1"
       sources."qs-6.4.0"
       sources."readable-stream-2.3.6"
+<<<<<<< HEAD
 <<<<<<< HEAD
       sources."request-2.81.0"
 =======
@@ -8663,6 +8804,9 @@ in
       sources."request-2.81.0"
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
+=======
+      sources."request-2.81.0"
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."rimraf-2.6.2"
       sources."safe-buffer-5.1.2"
       sources."safer-buffer-2.1.2"
@@ -8670,11 +8814,14 @@ in
       sources."set-blocking-2.0.0"
       sources."signal-exit-3.0.2"
 <<<<<<< HEAD
+<<<<<<< HEAD
 =======
 <<<<<<< HEAD
       sources."sshpk-1.14.2"
 =======
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
+=======
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."sntp-1.0.9"
       (sources."sshpk-1.14.2" // {
         dependencies = [
@@ -8682,9 +8829,12 @@ in
         ];
       })
 <<<<<<< HEAD
+<<<<<<< HEAD
 =======
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
 >>>>>>> nodePackages: meguca: 1.0.4 (2018-05-17) -> 1.0.5
+=======
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."string-width-1.0.2"
       sources."string_decoder-1.1.1"
       sources."stringstream-0.0.6"
@@ -8733,10 +8883,17 @@ in
   node-pre-gyp = nodeEnv.buildNodePackage {
     name = "node-pre-gyp";
     packageName = "node-pre-gyp";
+<<<<<<< HEAD
     version = "0.10.2";
     src = fetchurl {
       url = "https://registry.npmjs.org/node-pre-gyp/-/node-pre-gyp-0.10.2.tgz";
       sha512 = "16lql9QTqs6KsB9fl3neWyZm02KxIKdI9FlJjrB0y7eMTP5Nyz+xalwPbOlw3iw7EejllJPmlJSnY711PLD1ug==";
+=======
+    version = "0.10.1";
+    src = fetchurl {
+      url = "https://registry.npmjs.org/node-pre-gyp/-/node-pre-gyp-0.10.1.tgz";
+      sha512 = "354ilrqnamjvp509zxg2liq7483lr9rwynh048dzqqxw5z0dskc9f43p3wjgfmji1lk85idppiw9rqj4jlkypvlxkm0h0vrj45x7s7f";
+>>>>>>> nodePackages: meguca: 1.0.7 update
     };
     dependencies = [
       sources."abbrev-1.1.1"
@@ -8820,6 +8977,7 @@ in
   pnpm = nodeEnv.buildNodePackage {
     name = "pnpm";
     packageName = "pnpm";
+<<<<<<< HEAD
 <<<<<<< HEAD
     version = "2.7.0";
     src = fetchurl {
@@ -8831,6 +8989,12 @@ in
       url = "https://registry.npmjs.org/pnpm/-/pnpm-2.4.0.tgz";
       sha1 = "54c27537e831f91d5afe63320a5aa2df597efe84";
 >>>>>>> nodePackages: meguca: 1.0.5 -> 1.0.7
+=======
+    version = "2.6.2";
+    src = fetchurl {
+      url = "https://registry.npmjs.org/pnpm/-/pnpm-2.6.2.tgz";
+      sha1 = "5507ebe92373aa133c871c9571b5af73aac7728f";
+>>>>>>> nodePackages: meguca: 1.0.7 update
     };
     buildInputs = globalBuildInputs;
     meta = {
@@ -9280,7 +9444,19 @@ in
       sources."center-align-0.1.3"
       sources."chalk-1.1.3"
       sources."charenc-0.0.2"
+<<<<<<< HEAD
       sources."chokidar-2.0.4"
+=======
+      (sources."chokidar-2.0.4" // {
+        dependencies = [
+          sources."debug-2.6.9"
+          sources."is-accessor-descriptor-1.0.0"
+          sources."is-data-descriptor-1.0.0"
+          sources."is-descriptor-1.0.2"
+          sources."is-extendable-1.0.1"
+        ];
+      })
+>>>>>>> nodePackages: meguca: 1.0.7 update
       sources."ci-info-1.1.3"
       (sources."class-utils-0.3.6" // {
         dependencies = [
