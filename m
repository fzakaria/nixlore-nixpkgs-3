From: "David McKay" <rawkode@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pulumi: 1.4.0 -> 1.8.1
Date: Fri, 17 Jan 2020 15:19:07 +0000
Message-ID: <77948.patch.5b1768cbbafd@nixpkgs.nixlore.dev>
In-Reply-To: <77948@nixpkgs.nixlore.dev>
References: <77948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77948/commits/5b1768cbbafdc2507444adbde30a04f14d403282
X-GitHub-Login: rawkode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/pulumi/data.nix  | 34 +++++++++++++++----------------
 pkgs/tools/admin/pulumi/update.sh |  8 ++++----
 2 files changed, 21 insertions(+), 21 deletions(-)
 mode change 100644 => 100755 pkgs/tools/admin/pulumi/update.sh

diff --git a/pkgs/tools/admin/pulumi/data.nix b/pkgs/tools/admin/pulumi/data.nix
index 1edc80c24e2c..9f5f335ed8da 100644
--- a/pkgs/tools/admin/pulumi/data.nix
+++ b/pkgs/tools/admin/pulumi/data.nix
@@ -1,50 +1,50 @@
 # DO NOT EDIT! This file is generated automatically by update.sh
 { }:
 {
-  version = "1.4.0";
+  version = "1.8.1";
   pulumiPkgs = {
     x86_64-linux = [
       {
-        url = "https://get.pulumi.com/releases/sdk/pulumi-v1.4.0-linux-x64.tar.gz";
-        sha256 = "00ywy2ba4xha6gwd42i3fdrk1myivkd1r6ijdr2vkianmg524k6f";
+        url = "https://get.pulumi.com/releases/sdk/pulumi-v1.8.1-linux-x64.tar.gz";
+        sha256 = "00ksdz45464hyxlpyfrby5g3b4d5ma4ww3qshrawvyk2bq9a311a";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-random-v0.2.0-linux-amd64.tar.gz";
         sha256 = "1hj4gysjipd091f106a7xz02g9cail5d11rn6j08m0xphg9cf3fn";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-gcp-v1.4.1-linux-amd64.tar.gz";
-        sha256 = "0r6xpsb2riqmxwxw28lbi3xd7w4ds510gw99j1rr57h5b9bq19jj";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-gcp-v2.2.0-linux-amd64.tar.gz";
+        sha256 = "0snwhk9jng3lkh8z1fam9ydnky0myn4wdc3mi3xqxiwy40552vx8";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-kubernetes-v1.2.3-linux-amd64.tar.gz";
-        sha256 = "0m7fajy3cy1agsz787ak548khwj8rwahs1ibaswqfyyw092iyzb9";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-kubernetes-v1.4.3-linux-amd64.tar.gz";
+        sha256 = "054bzkmrirrprcanhqqs4gbf4g760l6j1z76fsjyv1ysz3gss2m3";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-aws-v1.7.0-linux-amd64.tar.gz";
-        sha256 = "1qw90l7h8yn06bz2l2995nbrc3svs223dm3ys1807amj4n2jyfwb";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-aws-v1.18.0-linux-amd64.tar.gz";
+        sha256 = "1y6rbm9hil77kbrr937pwm8d49h21h3269s8m6g646banphamj4f";
       }
     ];
     x86_64-darwin = [
       {
-        url = "https://get.pulumi.com/releases/sdk/pulumi-v1.4.0-darwin-x64.tar.gz";
-        sha256 = "02vqw9gn17dy3rfh0j00k9f827l42g3nl3rhlcbc8jbgx3n9c9qy";
+        url = "https://get.pulumi.com/releases/sdk/pulumi-v1.8.1-darwin-x64.tar.gz";
+        sha256 = "1cxiglmscz42jaz3mlhq8ia0vk3ap8whps3ppp56fmqyzpb04d0j";
       }
       {
         url = "https://api.pulumi.com/releases/plugins/pulumi-resource-random-v0.2.0-darwin-amd64.tar.gz";
         sha256 = "077j9fp8ix00rcqrq8qxk3kvz6gz6sknzb2iv3qjvkh6yh292mz3";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-gcp-v1.4.1-darwin-amd64.tar.gz";
-        sha256 = "1i2vf3bxwf8awvw183hq9bbnmznda1jpv1zqghgz2ybx4s0915nx";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-gcp-v2.2.0-darwin-amd64.tar.gz";
+        sha256 = "0x3ihq8fqyf3b2mdrn675c94r4yhqbbb74d7kc2lk0vmcsk7b2yf";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-kubernetes-v1.2.3-darwin-amd64.tar.gz";
-        sha256 = "123czx1c31r5r91k2jhdgmnffypnl8w1a6h9mr2rdhwgbx8hzq40";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-kubernetes-v1.4.3-darwin-amd64.tar.gz";
+        sha256 = "10rmnn2v7zazylnvjhppy9wagjg7d044g5kn138b30fg9pqf4n6p";
       }
       {
-        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-aws-v1.7.0-darwin-amd64.tar.gz";
-        sha256 = "0cl0vakppxi0v8ym8b4fzhzb10nl84wd0vfik8gpfwsg7zwdzhlp";
+        url = "https://api.pulumi.com/releases/plugins/pulumi-resource-aws-v1.18.0-darwin-amd64.tar.gz";
+        sha256 = "02ddp4dmvj7jb71pmcmdzmiicf941pjhn1wpkkydwjml64i8dp07";
       }
     ];
   };
diff --git a/pkgs/tools/admin/pulumi/update.sh b/pkgs/tools/admin/pulumi/update.sh
old mode 100644
new mode 100755
index 7cb500ee9d32..e73a69f97959
--- a/pkgs/tools/admin/pulumi/update.sh
+++ b/pkgs/tools/admin/pulumi/update.sh
@@ -1,12 +1,12 @@
 #!/usr/bin/env bash
 
-VERSION="1.4.0"
+VERSION="1.8.1"
 
 declare -A plugins
 plugins=(
-    ["aws"]="1.7.0"
-    ["gcp"]="1.4.1"
-    ["kubernetes"]="1.2.3"
+    ["aws"]="1.18.0"
+    ["gcp"]="2.2.0"
+    ["kubernetes"]="1.4.3"
     ["random"]="0.2.0"
 )
 
