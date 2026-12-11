From: "Ephemeral" <ephemeral.those316@slmails.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] morphe-desktop: 2.6.3 -> 2.8.0
Date: Fri, 11 Dec 2026 13:30:19 +0000
Message-ID: <600800.patch.d189032d842f@nixpkgs.nixlore.dev>
In-Reply-To: <600800@nixpkgs.nixlore.dev>
References: <600800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600800/commits/d189032d842f088d97b1e35fc2a0421816b72d39
X-GitHub-Login: Nadim147c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/morphe-desktop/deps.json   | 66 +++++++++++-----------
 pkgs/by-name/mo/morphe-desktop/package.nix |  4 +-
 2 files changed, 35 insertions(+), 35 deletions(-)

diff --git a/pkgs/by-name/mo/morphe-desktop/deps.json b/pkgs/by-name/mo/morphe-desktop/deps.json
index e100ee2ccd47..d3f6badea419 100644
--- a/pkgs/by-name/mo/morphe-desktop/deps.json
+++ b/pkgs/by-name/mo/morphe-desktop/deps.json
@@ -1,9 +1,9 @@
 {
-  "app_version": "2.6.3",
+  "app_version": "2.8.0",
   "x86_64-linux": {
     "skiko-awt": {
-      "url": "https://repo1.maven.org/maven2/org/jetbrains/skiko/skiko-awt/0.150.2/skiko-awt-0.150.2.jar",
-      "sha256": "0w811shmwqhf6j0d92zim12yj4wxfsgaw8ipvjpb9x9im7csjdkb"
+      "url": "https://repo1.maven.org/maven2/org/jetbrains/skiko/skiko-awt/0.156.1/skiko-awt-0.156.1.jar",
+      "sha256": "08l3lcdarfv5jq0ni9w45cb5dwjzbw8vj5ri1r598z0j96va91ks"
     },
     "jna": {
       "url": "https://repo1.maven.org/maven2/net/java/dev/jna/jna/5.19.1/jna-5.19.1.jar",
@@ -14,22 +14,22 @@
       "sha256": "10ig0nkcbvy8hj1wvq247xb8dc12nqj1b1hn9g1c7sa9nksn8f1v"
     },
     "oshi-core": {
-      "url": "https://repo1.maven.org/maven2/com/github/oshi/oshi-core/7.8.0/oshi-core-7.8.0.jar",
-      "sha256": "1lxy46bl9hgb23lpnbdp9118k7d65iv25izlvp7fkcsgylznf53i"
+      "url": "https://repo1.maven.org/maven2/com/github/oshi/oshi-core/7.9.0/oshi-core-7.9.0.jar",
+      "sha256": "040fibkm91741aj5b7vwy5gx43vbvngp2zf51ncvw7d0r3rg912d"
     },
     "oshi-common": {
-      "url": "https://repo1.maven.org/maven2/com/github/oshi/oshi-common/7.8.0/oshi-common-7.8.0.jar",
-      "sha256": "0z9asv7rwqjs664mbll2bjpbd2pbw4np08s9fqrkfgpg1zip1mg3"
+      "url": "https://repo1.maven.org/maven2/com/github/oshi/oshi-common/7.9.0/oshi-common-7.9.0.jar",
+      "sha256": "1d5kf9llrdls4ijjg733dhj8yry7sliyb1jc1zk6cbcfisc8ry7x"
     },
     "skiko-awt-runtime": {
-      "url": "https://repo1.maven.org/maven2/org/jetbrains/skiko/skiko-awt-runtime-linux-x64/0.150.2/skiko-awt-runtime-linux-x64-0.150.2.jar",
-      "sha256": "1hn5w4fi4xzq178fk78r6qj6wyrh6mmnlj3frayd0ks66zxgkhf6"
+      "url": "https://repo1.maven.org/maven2/org/jetbrains/skiko/skiko-awt-runtime-linux-x64/0.156.1/skiko-awt-runtime-linux-x64-0.156.1.jar",
+      "sha256": "0c4vaa8lqx1zyy735wla99bw1i0z5x0j3kxyypp79qns1q852hcp"
     }
   },
   "aarch64-linux": {
     "skiko-awt": {
-      "url": "https://repo1.maven.org/maven2/org/jetbrains/skiko/skiko-awt/0.150.2/skiko-awt-0.150.2.jar",
-      "sha256": "0w811shmwqhf6j0d92zim12yj4wxfsgaw8ipvjpb9x9im7csjdkb"
+      "url": "https://repo1.maven.org/maven2/org/jetbrains/skiko/skiko-awt/0.156.1/skiko-awt-0.156.1.jar",
+      "sha256": "08l3lcdarfv5jq0ni9w45cb5dwjzbw8vj5ri1r598z0j96va91ks"
     },
     "jna": {
       "url": "https://repo1.maven.org/maven2/net/java/dev/jna/jna/5.19.1/jna-5.19.1.jar",
@@ -40,22 +40,22 @@
       "sha256": "10ig0nkcbvy8hj1wvq247xb8dc12nqj1b1hn9g1c7sa9nksn8f1v"
     },
     "oshi-core": {
-      "url": "https://repo1.maven.org/maven2/com/github/oshi/oshi-core/7.8.0/oshi-core-7.8.0.jar",
-      "sha256": "1lxy46bl9hgb23lpnbdp9118k7d65iv25izlvp7fkcsgylznf53i"
+      "url": "https://repo1.maven.org/maven2/com/github/oshi/oshi-core/7.9.0/oshi-core-7.9.0.jar",
+      "sha256": "040fibkm91741aj5b7vwy5gx43vbvngp2zf51ncvw7d0r3rg912d"
     },
     "oshi-common": {
-      "url": "https://repo1.maven.org/maven2/com/github/oshi/oshi-common/7.8.0/oshi-common-7.8.0.jar",
-      "sha256": "0z9asv7rwqjs664mbll2bjpbd2pbw4np08s9fqrkfgpg1zip1mg3"
+      "url": "https://repo1.maven.org/maven2/com/github/oshi/oshi-common/7.9.0/oshi-common-7.9.0.jar",
+      "sha256": "1d5kf9llrdls4ijjg733dhj8yry7sliyb1jc1zk6cbcfisc8ry7x"
     },
     "skiko-awt-runtime": {
-      "url": "https://repo1.maven.org/maven2/org/jetbrains/skiko/skiko-awt-runtime-linux-arm64/0.150.2/skiko-awt-runtime-linux-arm64-0.150.2.jar",
-      "sha256": "0ndsvx8y5jqvfnsv3qv6rn7dghzh95bfid6yw2lxw2z5qrbl04ma"
+      "url": "https://repo1.maven.org/maven2/org/jetbrains/skiko/skiko-awt-runtime-linux-arm64/0.156.1/skiko-awt-runtime-linux-arm64-0.156.1.jar",
+      "sha256": "0wyfb9z577kfyx7hz8cc3rr9ppjyikqfd7f8mchhfpi5zm84rlmg"
     }
   },
   "x86_64-darwin": {
     "skiko-awt": {
-      "url": "https://repo1.maven.org/maven2/org/jetbrains/skiko/skiko-awt/0.150.2/skiko-awt-0.150.2.jar",
-      "sha256": "0w811shmwqhf6j0d92zim12yj4wxfsgaw8ipvjpb9x9im7csjdkb"
+      "url": "https://repo1.maven.org/maven2/org/jetbrains/skiko/skiko-awt/0.156.1/skiko-awt-0.156.1.jar",
+      "sha256": "08l3lcdarfv5jq0ni9w45cb5dwjzbw8vj5ri1r598z0j96va91ks"
     },
     "jna": {
       "url": "https://repo1.maven.org/maven2/net/java/dev/jna/jna/5.19.1/jna-5.19.1.jar",
@@ -66,22 +66,22 @@
       "sha256": "10ig0nkcbvy8hj1wvq247xb8dc12nqj1b1hn9g1c7sa9nksn8f1v"
     },
     "oshi-core": {
-      "url": "https://repo1.maven.org/maven2/com/github/oshi/oshi-core/7.8.0/oshi-core-7.8.0.jar",
-      "sha256": "1lxy46bl9hgb23lpnbdp9118k7d65iv25izlvp7fkcsgylznf53i"
+      "url": "https://repo1.maven.org/maven2/com/github/oshi/oshi-core/7.9.0/oshi-core-7.9.0.jar",
+      "sha256": "040fibkm91741aj5b7vwy5gx43vbvngp2zf51ncvw7d0r3rg912d"
     },
     "oshi-common": {
-      "url": "https://repo1.maven.org/maven2/com/github/oshi/oshi-common/7.8.0/oshi-common-7.8.0.jar",
-      "sha256": "0z9asv7rwqjs664mbll2bjpbd2pbw4np08s9fqrkfgpg1zip1mg3"
+      "url": "https://repo1.maven.org/maven2/com/github/oshi/oshi-common/7.9.0/oshi-common-7.9.0.jar",
+      "sha256": "1d5kf9llrdls4ijjg733dhj8yry7sliyb1jc1zk6cbcfisc8ry7x"
     },
     "skiko-awt-runtime": {
-      "url": "https://repo1.maven.org/maven2/org/jetbrains/skiko/skiko-awt-runtime-macos-x64/0.150.2/skiko-awt-runtime-macos-x64-0.150.2.jar",
-      "sha256": "15pzrly9yw4r6v2aq773039m2zb90xwf7037cyiankg9fqx1yyzp"
+      "url": "https://repo1.maven.org/maven2/org/jetbrains/skiko/skiko-awt-runtime-macos-x64/0.156.1/skiko-awt-runtime-macos-x64-0.156.1.jar",
+      "sha256": "0s18hg604xwwi6rj4xgw5avr80ipx7xpdvj99zhv2am1bdgh13j8"
     }
   },
   "aarch64-darwin": {
     "skiko-awt": {
-      "url": "https://repo1.maven.org/maven2/org/jetbrains/skiko/skiko-awt/0.150.2/skiko-awt-0.150.2.jar",
-      "sha256": "0w811shmwqhf6j0d92zim12yj4wxfsgaw8ipvjpb9x9im7csjdkb"
+      "url": "https://repo1.maven.org/maven2/org/jetbrains/skiko/skiko-awt/0.156.1/skiko-awt-0.156.1.jar",
+      "sha256": "08l3lcdarfv5jq0ni9w45cb5dwjzbw8vj5ri1r598z0j96va91ks"
     },
     "jna": {
       "url": "https://repo1.maven.org/maven2/net/java/dev/jna/jna/5.19.1/jna-5.19.1.jar",
@@ -92,16 +92,16 @@
       "sha256": "10ig0nkcbvy8hj1wvq247xb8dc12nqj1b1hn9g1c7sa9nksn8f1v"
     },
     "oshi-core": {
-      "url": "https://repo1.maven.org/maven2/com/github/oshi/oshi-core/7.8.0/oshi-core-7.8.0.jar",
-      "sha256": "1lxy46bl9hgb23lpnbdp9118k7d65iv25izlvp7fkcsgylznf53i"
+      "url": "https://repo1.maven.org/maven2/com/github/oshi/oshi-core/7.9.0/oshi-core-7.9.0.jar",
+      "sha256": "040fibkm91741aj5b7vwy5gx43vbvngp2zf51ncvw7d0r3rg912d"
     },
     "oshi-common": {
-      "url": "https://repo1.maven.org/maven2/com/github/oshi/oshi-common/7.8.0/oshi-common-7.8.0.jar",
-      "sha256": "0z9asv7rwqjs664mbll2bjpbd2pbw4np08s9fqrkfgpg1zip1mg3"
+      "url": "https://repo1.maven.org/maven2/com/github/oshi/oshi-common/7.9.0/oshi-common-7.9.0.jar",
+      "sha256": "1d5kf9llrdls4ijjg733dhj8yry7sliyb1jc1zk6cbcfisc8ry7x"
     },
     "skiko-awt-runtime": {
-      "url": "https://repo1.maven.org/maven2/org/jetbrains/skiko/skiko-awt-runtime-macos-arm64/0.150.2/skiko-awt-runtime-macos-arm64-0.150.2.jar",
-      "sha256": "1v3vdj0bvxc3ib0cmhrx7crwnljqgamw670129a29xqrlngm3smb"
+      "url": "https://repo1.maven.org/maven2/org/jetbrains/skiko/skiko-awt-runtime-macos-arm64/0.156.1/skiko-awt-runtime-macos-arm64-0.156.1.jar",
+      "sha256": "1mf15y4wxkfxp91sdc132j0hgwxja0zfimr5b6vsi8w8r7jrc8l9"
     }
   }
 }
diff --git a/pkgs/by-name/mo/morphe-desktop/package.nix b/pkgs/by-name/mo/morphe-desktop/package.nix
index 4f4d19038f46..c55f6565bd33 100644
--- a/pkgs/by-name/mo/morphe-desktop/package.nix
+++ b/pkgs/by-name/mo/morphe-desktop/package.nix
@@ -19,11 +19,11 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "morphe-desktop";
-  version = "2.6.3";
+  version = "2.8.0";
 
   src = fetchurl {
     url = "https://github.com/MorpheApp/morphe-desktop/releases/download/v${finalAttrs.version}/morphe-desktop-${finalAttrs.version}-all.jar";
-    hash = "sha256-IfjHo/kqgJ0dDxkn5s0TLrPAtcwEQ0H1WjiSrpAlRig=";
+    hash = "sha256-dVU6k+j+jhIDKg4M4RKRkais1ugZg2LkPcJhEhTl6tA=";
   };
 
   __structuredAttrs = true;
