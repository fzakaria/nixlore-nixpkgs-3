From: "koral" <koral@mailoo.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asciidoctor: 1.5.4 -> 1.5.5
Date: Sat, 29 Oct 2016 21:41:11 +0000
Message-ID: <19981.patch.e167da69fdd4@nixpkgs.nixlore.dev>
In-Reply-To: <19981@nixpkgs.nixlore.dev>
References: <19981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19981/commits/e167da69fdd4893c8fedd4218568cc7c675228a4
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../typesetting/asciidoctor/Gemfile.lock      | 38 +++++++-------
 pkgs/tools/typesetting/asciidoctor/gemset.nix | 52 +++++++++----------
 2 files changed, 45 insertions(+), 45 deletions(-)

diff --git a/pkgs/tools/typesetting/asciidoctor/Gemfile.lock b/pkgs/tools/typesetting/asciidoctor/Gemfile.lock
index fc0abf038a92..0212db3816a1 100644
--- a/pkgs/tools/typesetting/asciidoctor/Gemfile.lock
+++ b/pkgs/tools/typesetting/asciidoctor/Gemfile.lock
@@ -4,33 +4,33 @@ GEM
     Ascii85 (1.0.2)
     addressable (2.4.0)
     afm (0.2.2)
-    asciidoctor (1.5.4)
+    asciidoctor (1.5.5)
     asciidoctor-bespoke (1.0.0.alpha.1)
       asciidoctor (>= 1.5.0)
       slim (~> 3.0.6)
       thread_safe (~> 0.3.5)
-    asciidoctor-diagram (1.4.0)
+    asciidoctor-diagram (1.5.2)
       asciidoctor (~> 1.5.0)
-    asciidoctor-latex (1.5.0.8.dev)
+    asciidoctor-latex (1.5.0.17.dev)
       asciidoctor (~> 1.5, >= 1.5.2)
       htmlentities (~> 4.3)
       opal (~> 0.6.3)
-    asciidoctor-pdf (1.5.0.alpha.11)
-      asciidoctor (~> 1.5.0)
+    asciidoctor-pdf (1.5.0.alpha.13)
+      asciidoctor (>= 1.5.0)
       prawn (>= 1.3.0, < 3.0.0)
-      prawn-icon (= 1.0.0)
-      prawn-svg (= 0.21.0)
+      prawn-icon (= 1.2.0)
+      prawn-svg (>= 0.21.0, < 0.26.0)
       prawn-table (= 0.2.2)
       prawn-templates (= 0.0.3)
       safe_yaml (~> 1.0.4)
       thread_safe (~> 0.3.5)
       treetop (= 1.5.3)
     concurrent-ruby (1.0.2)
-    css_parser (1.4.1)
+    css_parser (1.4.6)
       addressable
     hashery (2.1.2)
     htmlentities (4.3.4)
-    json (1.8.3)
+    json (2.0.2)
     opal (0.6.3)
       source_map
       sprockets
@@ -45,30 +45,30 @@ GEM
     prawn (2.1.0)
       pdf-core (~> 0.6.1)
       ttfunk (~> 1.4.0)
-    prawn-icon (1.0.0)
+    prawn-icon (1.2.0)
       prawn (>= 1.1.0, < 3.0.0)
-    prawn-svg (0.21.0)
+    prawn-svg (0.25.2)
       css_parser (~> 1.3)
-      prawn (>= 0.8.4, < 3)
+      prawn (>= 0.11.1, < 3)
     prawn-table (0.2.2)
       prawn (>= 1.3.0, < 3.0.0)
     prawn-templates (0.0.3)
       pdf-reader (~> 1.3)
       prawn (>= 0.15.0)
-    rack (1.6.4)
+    rack (2.0.1)
     ruby-rc4 (0.1.5)
     safe_yaml (1.0.4)
-    slim (3.0.6)
-      temple (~> 0.7.3)
+    slim (3.0.7)
+      temple (~> 0.7.6)
       tilt (>= 1.3.3, < 2.1)
     source_map (3.0.1)
       json
-    sprockets (3.6.0)
+    sprockets (3.7.0)
       concurrent-ruby (~> 1.0)
       rack (> 1, < 3)
-    temple (0.7.6)
+    temple (0.7.7)
     thread_safe (0.3.5)
-    tilt (2.0.2)
+    tilt (2.0.5)
     treetop (1.5.3)
       polyglot (~> 0.3)
     ttfunk (1.4.0)
@@ -84,4 +84,4 @@ DEPENDENCIES
   asciidoctor-pdf
 
 BUNDLED WITH
-   1.11.2
+   1.13.6
diff --git a/pkgs/tools/typesetting/asciidoctor/gemset.nix b/pkgs/tools/typesetting/asciidoctor/gemset.nix
index 0c67be72e8ad..4c26c6a434a0 100644
--- a/pkgs/tools/typesetting/asciidoctor/gemset.nix
+++ b/pkgs/tools/typesetting/asciidoctor/gemset.nix
@@ -26,10 +26,10 @@
   asciidoctor = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0xrli1fjsf1f0h6d9g55vzivxbqac2ygawcacx5ijnqn522wg9qc";
+      sha256 = "0kj2lls8f83nlhfkdkmbf7k5q9c9kk1cc15b1a4dy6arx4yzmvw7";
       type = "gem";
     };
-    version = "1.5.4";
+    version = "1.5.5";
   };
   asciidoctor-bespoke = {
     source = {
@@ -42,26 +42,26 @@
   asciidoctor-diagram = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0yb2gqzzbvgf5im0bhv26s3h09m9m6a0pjlq3swqcvwi1szc64k5";
+      sha256 = "1di271v0ic6d5xkqbbwg6scjyj1ypklgy211gdmhf18xzpka3fvi";
       type = "gem";
     };
-    version = "1.4.0";
+    version = "1.5.2";
   };
   asciidoctor-latex = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0wdrhcxz0sz9kx2zxn3qbqm5p664n9gzvv3lmg3214pj3si5wxnn";
+      sha256 = "02qvn1ngp4s9y22vk23zzssd4w1bpyk84akjwiq6nqn8im6s4awz";
       type = "gem";
     };
-    version = "1.5.0.8.dev";
+    version = "1.5.0.17.dev";
   };
   asciidoctor-pdf = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "06jsbn1yiavg6r07k93rmjxj6ah8csqla5mpymqjzslrkgjg5brs";
+      sha256 = "0lp1q1yxy4y9k3znxxgj6pl0cbymz0yk5hsif73sg2bnpk62id9i";
       type = "gem";
     };
-    version = "1.5.0.alpha.11";
+    version = "1.5.0.alpha.13";
   };
   concurrent-ruby = {
     source = {
@@ -74,10 +74,10 @@
   css_parser = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "1ql5q4n39278prbdjdsxx9wkxkxblgzzn0qcdqnwibgd1dkvb5av";
+      sha256 = "0zsldn0ihmzl7nqk4lww9h8ijv1zb3l8g92y7b4w0da2d6cnyjw8";
       type = "gem";
     };
-    version = "1.4.1";
+    version = "1.4.6";
   };
   hashery = {
     source = {
@@ -98,10 +98,10 @@
   json = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "1nsby6ry8l9xg3yw4adlhk2pnc7i0h0rznvcss4vk3v74qg0k8lc";
+      sha256 = "1lhinj9vj7mw59jqid0bjn2hlfcnq02bnvsx9iv81nl2han603s0";
       type = "gem";
     };
-    version = "1.8.3";
+    version = "2.0.2";
   };
   opal = {
     source = {
@@ -146,18 +146,18 @@
   prawn-icon = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "07dcsvxg52zdywhg28p6zsbj7ybz3xzbklawc1n7jwym2mli3916";
+      sha256 = "101npavqvv5w44vgphlkqn3gdawxmsnd4j8bk6lzbxz7niqgaqny";
       type = "gem";
     };
-    version = "1.0.0";
+    version = "1.2.0";
   };
   prawn-svg = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "1p5fsamh33xqp2gld0j4ii80awsxmm4ffp5pq13m0s1gavzaapc3";
+      sha256 = "19zc7i6jxycs9m00frvv9g3x98sgzsyb1xf1xnn3h1ki574ibnip";
       type = "gem";
     };
-    version = "0.21.0";
+    version = "0.25.2";
   };
   prawn-table = {
     source = {
@@ -178,10 +178,10 @@
   rack = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "09bs295yq6csjnkzj7ncj50i6chfxrhmzg1pk6p0vd2lb9ac8pj5";
+      sha256 = "053bqbrxr5gjw5k3rrmh6i35s83kgdycxv292lid072vpwrq1xv1";
       type = "gem";
     };
-    version = "1.6.4";
+    version = "2.0.1";
   };
   ruby-rc4 = {
     source = {
@@ -202,10 +202,10 @@
   slim = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "1szs71hh0msm5gj6qbcxw44m3hqnwybx4yh02scwixnwg576058k";
+      sha256 = "122hmc2kn3g151m8c41imadw29mghnsjwyzj8wav5zb1q69y4iqp";
       type = "gem";
     };
-    version = "3.0.6";
+    version = "3.0.7";
   };
   source_map = {
     source = {
@@ -218,18 +218,18 @@
   sprockets = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "16fnlp4fqzrdxlbalbx3r0bir7dwyr1asg7s9lsmmczngl0x7fw7";
+      sha256 = "0jzsfiladswnzbrwqfiaj1xip68y58rwx0lpmj907vvq47k87gj1";
       type = "gem";
     };
-    version = "3.6.0";
+    version = "3.7.0";
   };
   temple = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0ysraljv7lkb04z5vdyrkijab7j1jzj1mgz4bj82744dp7d0rhb0";
+      sha256 = "0xlf1if32xj14mkfwh8nxy3zzjzd9lipni0v2bghknp2kfc1hcz6";
       type = "gem";
     };
-    version = "0.7.6";
+    version = "0.7.7";
   };
   thread_safe = {
     source = {
@@ -242,10 +242,10 @@
   tilt = {
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0lkd40xfdqkp333vdfhrfjmi2y7k2hjs4azawfb62mrkfp7ivj84";
+      sha256 = "0lgk8bfx24959yq1cn55php3321wddw947mgj07bxfnwyipy9hqf";
       type = "gem";
     };
-    version = "2.0.2";
+    version = "2.0.5";
   };
   treetop = {
     source = {
