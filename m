From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chuckya: 0-unstable-2026-12-08 -> 0-unstable-2026-12-18
Date: Mon, 21 Dec 2026 11:16:39 +0000
Message-ID: <605449.patch.95b85b27d285@nixpkgs.nixlore.dev>
In-Reply-To: <605449@nixpkgs.nixlore.dev>
References: <605449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605449/commits/95b85b27d2853ec7b3cdc89c0f09ba3893aca098
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chuckya/gemset.nix          | 126 ++++++++++----------
 pkgs/by-name/ch/chuckya/missing-hashes.json |  38 +++---
 pkgs/by-name/ch/chuckya/package.nix         |   8 +-
 3 files changed, 88 insertions(+), 84 deletions(-)

diff --git a/pkgs/by-name/ch/chuckya/gemset.nix b/pkgs/by-name/ch/chuckya/gemset.nix
index 96e265765cb6..fea7a389ab84 100644
--- a/pkgs/by-name/ch/chuckya/gemset.nix
+++ b/pkgs/by-name/ch/chuckya/gemset.nix
@@ -336,10 +336,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1yn1xmsy0gci5cymp9ia7i7sh2gw2hx9msfv0s7pmqv3a3xzsiq8";
+      sha256 = "04gva99cb688yqg7lrchs3kh5k1brhmbabwnq83qyv235la3wcck";
       type = "gem";
     };
-    version = "1.1312.0";
+    version = "1.1316.0";
   };
   aws-sdk-core = {
     dependencies = [
@@ -356,10 +356,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "03arjw4za7fpixsdcxibxkc2hipggip95mdkddss0pl6hmiipk6y";
+      sha256 = "0w568cqzkn6q5l5acawxl4c6fx21diz35508lbawzi9aasc151cz";
       type = "gem";
     };
-    version = "3.272.0";
+    version = "3.274.0";
   };
   aws-sdk-kms = {
     dependencies = [
@@ -554,10 +554,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1drb6a74qfzdilyjfx6vhcmps4mj15h14zmw4k9y7xbbvbf4kmzh";
+      sha256 = "0pj040wjzqzrjhd4kjabfkfq8mvdw81s8vc9ngw2m0r0xinf8v7k";
       type = "gem";
     };
-    version = "1.26.2";
+    version = "1.27.0";
   };
   brakeman = {
     dependencies = [ "racc" ];
@@ -637,10 +637,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0d6vx1z33i1il3csi86jpbgmgdcm5la7p2ghkgjx2qq7nq5y6knj";
+      sha256 = "1ddrdyn997p38m0236fakg3iwg77yr2nbzl8ph0b4hdm9kdrcqr8";
       type = "gem";
     };
-    version = "0.5.15";
+    version = "0.5.16";
   };
   case_transform = {
     dependencies = [ "activesupport" ];
@@ -826,10 +826,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1zjfw8xs3zlqaa07s4m500x84i6437l9r9mk4dwqx7y5lb3la0bs";
+      sha256 = "0p11m8dwdw5vckkw1gkx7rfh3lf0hgkxs25gyfml4b8bdcjd8fax";
       type = "gem";
     };
-    version = "1.0.8";
+    version = "1.0.9";
   };
   css_parser = {
     dependencies = [
@@ -908,10 +908,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1djjx5332d1hdh9s782dyr0f9d4fr9rllzdcz2k0f8lz2730l2rf";
+      sha256 = "155q07qbrzxxiwa8wdzz25iifqynxdpylzq850mz188i327ln4lg";
       type = "gem";
     };
-    version = "1.11.1";
+    version = "1.11.2";
   };
   debug_inspector = {
     groups = [
@@ -1707,20 +1707,20 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1m8lcj26n7qchw21iaafk96mzsqj8b6kjnr455k430269jzrppc3";
+      sha256 = "1hdrwkqiw0ajligk4fkc5p9xsyy7rkcmmbm5s1n6ddiacbhsxx0x";
       type = "gem";
     };
-    version = "0.9.5";
+    version = "0.9.6";
   };
   ipaddr = {
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0cryhxm6297bgczlzsgpr3h9ag9966w7nqq1hk8i9k7knw8r4vkv";
+      sha256 = "0i6w9c5d2cqvaw541nig1b4n0z3nhv0vy0y76kw6z6qfwlyv15q7";
       type = "gem";
     };
-    version = "1.3.1";
+    version = "1.3.2";
   };
   irb = {
     dependencies = [
@@ -2045,10 +2045,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "16zgw608sqmv5aijj6xmm4kf1wzbh3564xx006wcj9zcgl200qg4";
+      sha256 = "09f99jpy87m8nq7knhxii84rlazxm9042kcx1z1j9mqjbq86rxky";
       type = "gem";
     };
-    version = "0.8.1";
+    version = "0.8.2";
   };
   llhttp-ffi = {
     dependencies = [
@@ -2210,10 +2210,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1jnghvdrmvbpz6zlr3x0vfrzm3h8xzgpm2416s1c9h978lw8j14a";
+      sha256 = "11c17mfsm8k2f2ssw8nxhzgfziszyh80hns9l7gbgrblvqkrgfj0";
       type = "gem";
     };
-    version = "3.2026.1129";
+    version = "3.2026.1209";
   };
   mini_mime = {
     groups = [
@@ -2296,15 +2296,18 @@
     version = "0.3.0";
   };
   net-http = {
-    dependencies = [ "uri" ];
+    dependencies = [
+      "net-protocol"
+      "uri"
+    ];
     groups = [ "default" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "15k96fj6qwbaiv6g52l538ass95ds1qwgynqdridz29yqrkhpfi5";
+      sha256 = "09vwk1kab811q2qyk9yh9imc6naz22zzfarzqirljwh5gbizcbqs";
       type = "gem";
     };
-    version = "0.9.1";
+    version = "0.10.0";
   };
   net-imap = {
     dependencies = [
@@ -2536,10 +2539,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1xqzls5y2fn2d5080gjmw01y8n1wz5879pfmbvyv6h32xa3rjzyh";
+      sha256 = "0wd02bk7m38mvx98lfr3kj5ch0mv5jnmikfc3df1080hibywzy24";
       type = "gem";
     };
-    version = "1.11.1";
+    version = "1.12.0";
   };
   opentelemetry-common = {
     dependencies = [ "opentelemetry-api" ];
@@ -2569,10 +2572,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0dk1ly510q0jy3iz0vfy4icvnhs0sismywxc4zaz9rfwaykbvj7d";
+      sha256 = "0g0mg49vi5d6iqk36r9sggx4smzf0b7wl698badzzbv2s194bi9h";
       type = "gem";
     };
-    version = "0.37.0";
+    version = "0.37.1";
   };
   opentelemetry-exporter-otlp-common = {
     dependencies = [
@@ -2588,10 +2591,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1n2wch7wm0vrm0r17s89iq7nvmnnrmsxinq7n5hbjrw2n4sywbm5";
+      sha256 = "014a7vdi7r72qvvbjkqnm6c3sa2i78ywhifl8n6vvvbvy47pgqik";
       type = "gem";
     };
-    version = "0.4.0";
+    version = "0.4.1";
   };
   opentelemetry-helpers-sql = {
     dependencies = [ "opentelemetry-api" ];
@@ -2767,10 +2770,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1inkzvkn57yf4xvl0iiyh2p1sg6drfknxq5qnlfyh168yr91r7vs";
+      sha256 = "1d30ix8xmqsn1lg8fzarqiy8aqah6l9gkprjqq58c9yavlim6cs5";
       type = "gem";
     };
-    version = "0.29.1";
+    version = "0.29.2";
   };
   opentelemetry-instrumentation-faraday = {
     dependencies = [ "opentelemetry-instrumentation-base" ];
@@ -2789,10 +2792,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1j2m21smk0wfcjwi64ls2mas520qwcgxkq4rbsr8dlw1mfg67lin";
+      sha256 = "1i423rlzrw0fjvw26zd7yyw0hac5bcl5fn5nvigy74igjdqjcarh";
       type = "gem";
     };
-    version = "0.30.0";
+    version = "0.31.0";
   };
   opentelemetry-instrumentation-http_client = {
     dependencies = [ "opentelemetry-instrumentation-base" ];
@@ -2826,10 +2829,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0fl0d7lrgpf1whzrb4sq2k689dhdqks18ri19l7agkxy5klrydr0";
+      sha256 = "0ls572pvpfywxnn2vfynvyiaqxab8p7gyhwwrkwbddpm0n6axlx8";
       type = "gem";
     };
-    version = "0.37.1";
+    version = "0.37.2";
   };
   opentelemetry-instrumentation-rack = {
     dependencies = [ "opentelemetry-instrumentation-base" ];
@@ -2868,10 +2871,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1v25jpq6s68qb5r7i5alr6jma57kx9and13yz6ggfwkzzwqmv1az";
+      sha256 = "0cjlybrqfaz4ic5kiz0zq36lc62dfb5p73zsly1szlz7x5s7wvqg";
       type = "gem";
     };
-    version = "0.29.0";
+    version = "0.29.1";
   };
   opentelemetry-instrumentation-sidekiq = {
     dependencies = [ "opentelemetry-instrumentation-base" ];
@@ -2879,10 +2882,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1p5av36xg4imnq54cn971s3pzl1xkvcr8z7y751f39a1j35s1lmi";
+      sha256 = "191z8v8hcc8kqkjj696sr32wzw33dv29zzwgmwlrlp2ji3rfrj4h";
       type = "gem";
     };
-    version = "0.29.0";
+    version = "0.29.1";
   };
   opentelemetry-logs-api = {
     dependencies = [ "opentelemetry-api" ];
@@ -2938,10 +2941,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0m37xhf6mf8s92pckydx0aykj3fd4y5zzvj96lj31vy7b8qwrjci";
+      sha256 = "13kcbj83l2gisyh4zj7c39qj0b6iwsl05qichgk8gxx2ln0a4qd0";
       type = "gem";
     };
-    version = "1.13.1";
+    version = "1.14.0";
   };
   opentelemetry-semantic_conventions = {
     dependencies = [ "opentelemetry-api" ];
@@ -2952,10 +2955,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "04w52rj08nj62c2prdfdggrlf7sibydz59pp10fb04rg8a9qg6xh";
+      sha256 = "1dawhcddqrqwwyhq3zxbm43hslgx3hmbx4k6awjy289lglcbb9gn";
       type = "gem";
     };
-    version = "1.44.0";
+    version = "1.45.0";
   };
   orm_adapter = {
     groups = [
@@ -3051,10 +3054,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1yval9rdbc0p01dmf8zwm953w1hk0ggdp1pgr7a87s442983ddgp";
+      sha256 = "0hhglz159vwq02ccc02a8c6n77q8g0l5d6i84cqlnmb738rxyfp0";
       type = "gem";
     };
-    version = "1.7.0";
+    version = "1.7.1";
   };
   pghero = {
     dependencies = [ "activerecord" ];
@@ -3464,10 +3467,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1wvcbdslb5gfvs9dw7kscd9da3xfyr3mdh1w4a28vwmy19ngvmaj";
+      sha256 = "0x7qmm0x0z8dgzsvdkxrqq660dhbhg9b3qrb0rlmhzchp2i4y0wy";
       type = "gem";
     };
-    version = "8.1.0";
+    version = "8.1.2";
   };
   railties = {
     dependencies = [
@@ -3714,10 +3717,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "0hninnbvqd2pn40h863lbrn9p11gvdxp928izkag5ysx8b1s5q0r";
+      sha256 = "060nyfw48r356h804l27l4idallm5qmjj0ayfa3f7ggnrh76ckxm";
       type = "gem";
     };
-    version = "3.4.4";
+    version = "3.4.7";
   };
   rotp = {
     groups = [ "default" ];
@@ -4141,10 +4144,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "15vvlwryigvzndh24r8ac2yr837pw1gfz2nd9kd45vk97z54mhc4";
+      sha256 = "0mnq6m3ywr592b4dblks8k6wxg395lygfnirxg8zizxjzjbg5bhz";
       type = "gem";
     };
-    version = "7.0.2";
+    version = "7.0.4";
   };
   scenic = {
     dependencies = [
@@ -4202,10 +4205,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "059lvv3qdmgq76shrv9zp54q0xa8g7178nqxpx31hbn3wv3libci";
+      sha256 = "014i3z957r8nw9vv7rv7h3pkfrcvgyik6mr2flxnhfqdn0yy1k97";
       type = "gem";
     };
-    version = "8.1.7";
+    version = "8.1.8";
   };
   sidekiq-bulk = {
     dependencies = [ "sidekiq" ];
@@ -4470,10 +4473,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "07gv4p6czd3n4nmjy9aqdyyl3vqdba98nxs13kk0rqgxcamhrpcm";
+      sha256 = "02mrqmasv9vcd276dcfizmfvvan1k7sv8826l0y9lj21x3smp88a";
       type = "gem";
     };
-    version = "1.6.4";
+    version = "1.7.0";
   };
   thor = {
     groups = [
@@ -4674,10 +4677,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1yv9n69g99wldlx04q3my61jy5cf75z5xvd0n1465vxvxac2wac9";
+      sha256 = "1g7irr0anbz730fjwycnkbraj8lzck408ri8rbkhw2307a96z63v";
       type = "gem";
     };
-    version = "1.1.2";
+    version = "1.1.3";
   };
   useragent = {
     groups = [
@@ -4775,16 +4778,17 @@
     dependencies = [
       "addressable"
       "crack"
+      "diff-lcs"
       "hashdiff"
     ];
     groups = [ "test" ];
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "1qkp918ifs95yzjxf12fm9ffi7dhj3af8d8bgdv2fiqq7dhz8yal";
+      sha256 = "05xcbap81rjsam0p7lz24s7wl90lcxz6mhl0c7p5vn37p67r5myl";
       type = "gem";
     };
-    version = "3.42.0";
+    version = "5.1.0";
   };
   webpush = {
     dependencies = [
@@ -4821,10 +4825,10 @@
     platforms = [ ];
     source = {
       remotes = [ "https://rubygems.org" ];
-      sha256 = "07mvc2k0vjiglmz2cr42ga0dyq4xr5hwfv28dnw56zzp6h45qv4b";
+      sha256 = "0xpm74rr517v5j7h3gs0qp9yh6i8yqjgg3pcibjfqivkk3ybf2g2";
       type = "gem";
     };
-    version = "0.9.1";
+    version = "0.9.2";
   };
   websocket-extensions = {
     groups = [
diff --git a/pkgs/by-name/ch/chuckya/missing-hashes.json b/pkgs/by-name/ch/chuckya/missing-hashes.json
index 1d7c682b51f8..43ab31d88d90 100644
--- a/pkgs/by-name/ch/chuckya/missing-hashes.json
+++ b/pkgs/by-name/ch/chuckya/missing-hashes.json
@@ -83,25 +83,25 @@
   "@oxc-resolver/binding-wasm32-wasi@npm:11.21.2": "7720df9e102a768d7808095d58ac83aefb80865da98420b4c3ca602314dd15473cc34fb902ffcb18f821eb4312f3c0ef0894944c05128f19e3fee2761bc5bb58",
   "@oxc-resolver/binding-win32-arm64-msvc@npm:11.21.2": "19f879349d9b4752ffafa8047da28e348ae674a7076f375f43cc3e31a147f148851cea357ec00fade2cf8dad6d6e0b75652a25e41435dbe38882cb2afa62062b",
   "@oxc-resolver/binding-win32-x64-msvc@npm:11.21.2": "a3a42d8b201e21933496d2a0cd7188484261fd7355ca58d8dc0d4904b1fbaa4e943764e74dfbcf04c084847e30b17636fe955ba023e8d4c83e12da369913ead2",
-  "@oxfmt/binding-android-arm-eabi@npm:0.70.0": "f3aae5cb2dfb814af4dd09fbc2efcdbeb60a5d69570fe121871eed5b620f5d5fdedeea9086442835e0598ad3f36670f949c1169d42bcedf0f0fd2775dca72c81",
-  "@oxfmt/binding-android-arm64@npm:0.70.0": "d0b3e1c7930f0d7da8e654a2c19e5ee87d36ea1403522380426527d840992336090d4276eff7cb4dd3f7d4abaae614a35784fe801bfdee938f50a2744eb344fc",
-  "@oxfmt/binding-darwin-arm64@npm:0.70.0": "2955b64f114f31418a59df0f71f56c5251b081e28462f94490e3a1580ba2e12e9d30e2dbc4c5b94ce2c87f0395fa912aa0225831ee2b72b0d55c74edefc67941",
-  "@oxfmt/binding-darwin-x64@npm:0.70.0": "a7dac0504dc44c47a1a27c98d6941fbca7f71c94ceb8c8f71f8bfcbbcdbfe112dd18eeb8c2ce8aee333dee28b30481fc6a412ea20323a75502b0ee76473e9cb5",
-  "@oxfmt/binding-freebsd-x64@npm:0.70.0": "8b67a0a46c4f2f6afd3f55213e904ecddb1c1395ea6efa85c2c26c647c94fd9744ec8be102cefbc7298e721e3680465d4df83d783d59350355bdea893d1cab9f",
-  "@oxfmt/binding-linux-arm-gnueabihf@npm:0.70.0": "1630fdb3abe56983caead781f9e43e3c222b9287b0484df3b45d806d163e542294e2d261a7024f8661b10344ce0612d64ed8d2bdb803653e35ae5b60f7e7161e",
-  "@oxfmt/binding-linux-arm-musleabihf@npm:0.70.0": "24bed9de838faa4f4d3e5af04174d7c0682e37934f73219dfa0750c697545ce20b53d67da7dc67d5a9d3844e61fbbd3b280bbedae45d21a731a61c52d7315ac6",
-  "@oxfmt/binding-linux-arm64-gnu@npm:0.70.0": "4f4031cec1ba423d011fe5188e6fd4b8728485b8ede2825de1a7148c1e1b452e2afe5b16d1d278991d6dc126912ede4089a8be2b1343e9a9c6c041e3fc7e9525",
-  "@oxfmt/binding-linux-arm64-musl@npm:0.70.0": "41d2987412f8019352815f3e8976fc84bd9573097450ae84eca646ebd305d0d93d89b8ea9e3d78fd515ad175d8cff88c49b1975f1b5b162ba4b69984dc47c043",
-  "@oxfmt/binding-linux-ppc64-gnu@npm:0.70.0": "3ee0a4807da901e976a98d382247c63ff88c88fe6cafc5390bc08103c557bd2b8b844e47c99a8cbd0d06035c7ae08895fefd52f0725b4b352313253b81ae45ab",
-  "@oxfmt/binding-linux-riscv64-gnu@npm:0.70.0": "d3db2e3bece08cc4f73f8d029fe3829d4f456b79195dc0e6b5b6d3bf8e2e0ab8c7faeb62d2e9e23484f168cd9dbf7498b16cad9fc6c17e87e7cf8ca76fbc251d",
-  "@oxfmt/binding-linux-riscv64-musl@npm:0.70.0": "9a37759241f480602af345a6023bb81c4fc999578b099271c5b27086dea892fe3fcc141561dbda5d85b3f8e91896af766411b52cdc8dbf705cb2844b2327007c",
-  "@oxfmt/binding-linux-s390x-gnu@npm:0.70.0": "83989c86afbc69646c7ecc92e3027344bf0fed55bac0086e311dd52c30ba2567546ab3d5cd5814cdf5d492963cad1ff1df7ad35f5675e3c5b8235ff791082717",
-  "@oxfmt/binding-linux-x64-gnu@npm:0.70.0": "401355d3f2963632a8d8de9906cc58a96f9bd7a7fcb951f62e12da26f8197fb3a6bf9fb4f721cbd677a4242dfb0af98f2cd8e592f607d97f30cb7dd24a10c493",
-  "@oxfmt/binding-linux-x64-musl@npm:0.70.0": "55202881323a5e919d8bdfe103f7b5f98cbf02932e026c77d7b1478d1d7462c1ddb0204a4d840fc5e2133848ded563b08975bca28e3e1e0bf5491a03f3ccd38b",
-  "@oxfmt/binding-openharmony-arm64@npm:0.70.0": "2f113f422edd7d9925d7c494b9d99df308242247783424e72c0ffb7a575bb18cb3130697d39131729af8c3fc3b79e33e1470f4d3ac4e036adf1e30561b8f7094",
-  "@oxfmt/binding-win32-arm64-msvc@npm:0.70.0": "e8df6ed14da24fdc05eaed88a75d47216d8b24d4763c08c8589e877e6528fef936024e182cb09ef5fe8908f7e8e7617f0b0cc9edeb53a2ccb007c8237595b902",
-  "@oxfmt/binding-win32-ia32-msvc@npm:0.70.0": "accfc38c5dc7758e183ba8936f27fd76ac20b6f5df4f1cfb9e7d15d2beef73b04a1c331102f4be1ff1a72bced14103689dfb6c8f88580488d9bc53053ada9ff7",
-  "@oxfmt/binding-win32-x64-msvc@npm:0.70.0": "808c18af1e4075f74c3d2b20f9357885a42c626b2924b3dda67f010ede59f4c2997e00040a97e9f4e8e2a459dbfba3d842cd5006162acfdab955bf279b297169",
+  "@oxfmt/binding-android-arm-eabi@npm:0.82.0": "b278e287e6fae1101333efb2ec5ce2b485754d3694c72121476996b7b7089b39f4836fb343d305b59f79cc177257010ea7d58dbdcb2acbfda6ce1232a68cae29",
+  "@oxfmt/binding-android-arm64@npm:0.82.0": "9a357f59a5d49ea35cc4b6382dc1db694bb07b3753aa590669389c670e368ac9e15a09b397903ed8ff5867c162131febca88cd02e980fc87361ad677d405fff1",
+  "@oxfmt/binding-darwin-arm64@npm:0.82.0": "a253f1f38553a139f8a51461af28652abb23a7d34e7f1fe0c3add17352004ec01b8a40759108b023daac96e424d7b8c8d8bce6cee8306dd01ad6bd1208666134",
+  "@oxfmt/binding-darwin-x64@npm:0.82.0": "5ce7523e93b13a23e940c81c6dc4fbd36e3e9465ae339ce1d8adc53b4b5a958011c7312e7e591a536d19e7fef9e2ce29c667656f73ec3c82a4f418d5926f379e",
+  "@oxfmt/binding-freebsd-x64@npm:0.82.0": "ac69feee480568e28c927726326084be10fa6b37e03c498df0c3bd4a5c8c03fcdae8cb8eadc5a2a6c1b6d0ae9a18314605a33c61e160c307070b72989364bde2",
+  "@oxfmt/binding-linux-arm-gnueabihf@npm:0.82.0": "35e676c12f5e89c7c73d5a546f348df924da350efdd1a73fd9a18b0bfb4e01da74c5e25d61a6639f70c3e76935bdf7cb7faa90c591568999d745add384b5c531",
+  "@oxfmt/binding-linux-arm-musleabihf@npm:0.82.0": "bf8a9ff60eba07d1dd528a45e387875dbac3e48368655072adb5439d90d039a8b28d64c716840e97da77b632ec187ac4acdb595f9ed70e4e4f2d677ae4810e96",
+  "@oxfmt/binding-linux-arm64-gnu@npm:0.82.0": "8d05bd3fef4472da851593dc85ed3b2701d5e61d8d67d8fea254db1cb7ec4fa4090d0216e19d3f56c0afcc34de22a434c4e16afbf713c38c05003764aa9e8558",
+  "@oxfmt/binding-linux-arm64-musl@npm:0.82.0": "e52421e25e65975f11750f2b6e3dcae906b41b540e824a743dcc781c38aa9637886c0fd0090a204cbcf4fcce2dfb8a035e9678d728baf1e3b3c7fac1550921c7",
+  "@oxfmt/binding-linux-ppc64-gnu@npm:0.82.0": "b89b9dc371c7f240e1dca19b6b5448921831baf15466c76265a04024d899ef255317bf8b64681da88a6d3fcc9ca6394806e7d672fdd231fd0dc5fae6eee24b14",
+  "@oxfmt/binding-linux-riscv64-gnu@npm:0.82.0": "dca43013bb2246b8ead1ab64029abbb6a41def89ff2ce4c0ae195bb1e7bb4e6f9601df965327b21d0ed28ac77e39faa471e4599baf0049269edd1a88684412e9",
+  "@oxfmt/binding-linux-riscv64-musl@npm:0.82.0": "90022755c54e463a26cf9f36a33c7cccea96c623cae4e5309e12f7fd4b9f74ca2d62adc5579661392832dd2c8a8de6367a893ba14bee0b123b0c4ccbf815ff4e",
+  "@oxfmt/binding-linux-s390x-gnu@npm:0.82.0": "51f9c1d116a3b80a6649478f959d7f3eef6c23ae16e69917565cca2cda1abd08f34f6c94aff3fdaa9d8ecbb99a62c15521fbf1678fc11c2f89dff2796e88303b",
+  "@oxfmt/binding-linux-x64-gnu@npm:0.82.0": "0b7e4844a74c167cdfef1adc049e9ec0ecb8791a1c7599dc1bba1dc51191f2a8e2211fbdbfb2fd1aa45db0540ef6c70df784fef4ab6f67fb70b60ba903f90bc0",
+  "@oxfmt/binding-linux-x64-musl@npm:0.82.0": "571ddf6ebdb9328ec0e3d900658f18f71f7d107647066f1c90ff12c18cd498da1195a85cb37ee70169b533d2481a8daf751424d0dc1b2e202f6ac51fc53489d8",
+  "@oxfmt/binding-openharmony-arm64@npm:0.82.0": "844c1d851f3cad17ba8782c25a6c060b70be4e075c72c6b9e5ac8a7af43f30c7846bd19acefceae2f0bd66bb72aeb0115b084801bcfedb673a15ae05ab657afa",
+  "@oxfmt/binding-win32-arm64-msvc@npm:0.82.0": "1b153416a2e113b692d74eeca22b53c754ee2e5d15262721983af3941e31dbb805b6fc3a5c64bad6930e6a39463fa391cc05b485767ce2b41d8bf8ba651b5e4a",
+  "@oxfmt/binding-win32-ia32-msvc@npm:0.82.0": "fd00d27d75b2f0b330a9274788d01f41999b0e91b12d33349e41ada3c71ad863f57664f1207f91325a555a968b54c2a0b96d024ee8c213ed41e789c776a6ede9",
+  "@oxfmt/binding-win32-x64-msvc@npm:0.82.0": "9c54ebbc547518701137b3c752ce590a14be27f3343d4584e0548cf152dd1937f3f6aa4424016077d9f031226810389ce42721e6815bb39a313fb4083020eb93",
   "@parcel/watcher-android-arm64@npm:2.6.0": "0f640015f902d28cb333c52a7c0c0dde0fd77aeaa989ca1ddd3038f408f80ea9c2a21cf180ec044ae8599e6ec6c772f853b53d8ec952992f1ba281e7db05a5b6",
   "@parcel/watcher-darwin-arm64@npm:2.6.0": "8c18d0692f64c209d61a70f054cb8dd9502519ef698730b9aaf8dc975aacc5bbc6c47f84b6ba0da1fd140aa5446673b2cfcaf79a2395951cd7889d900a37fe56",
   "@parcel/watcher-darwin-x64@npm:2.6.0": "0de8694d4f2c4c99176bbc18f667ebf3971b628306ee62b68b11df00b9aacdf1ecc54ea8ed6b54278d6dc291f1585a416c6732e8f6e696d6a6590c266a5c3c16",
diff --git a/pkgs/by-name/ch/chuckya/package.nix b/pkgs/by-name/ch/chuckya/package.nix
index 25b84cc13872..cf197bc38c39 100644
--- a/pkgs/by-name/ch/chuckya/package.nix
+++ b/pkgs/by-name/ch/chuckya/package.nix
@@ -7,21 +7,21 @@
   patches ? [ ],
   gemset ? ./gemset.nix,
   yarnMissingHashes ? ./missing-hashes.json,
-  yarnHash ? "sha256-8VDd2oqDdC2ElOHbUKvIyBgMtR2CtvEhhbAy5oioEi4=",
+  yarnHash ? "sha256-SSSrrjCoDJBJofAID5qPdIIpaQxSWH/OELp1OCX31uE=",
 }:
 
 let
   src = fetchFromGitHub {
     owner = "TheEssem";
     repo = "mastodon";
-    rev = "c13f19b9e197a8227fe8f323878af28073e0f353";
-    hash = "sha256-xBrSS1fruccud4ygFB/2Lel6w4aP4EE0YQMWuOLQmHs=";
+    rev = "2ec059d357179b74fc33c563a35d0167f1740f7f";
+    hash = "sha256-mBhUDl1uc8ZEYvNXJ4yiGSMgYrbe/PC1lIMTtkg9MUc=";
   };
 in
 
 (mastodon.override {
   pname = "chuckya";
-  version = "0-unstable-2026-12-08";
+  version = "0-unstable-2026-12-18";
 
   srcOverride = applyPatches { inherit src patches; };
 
