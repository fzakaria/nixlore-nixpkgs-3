From: "Kevin Tham" <ktham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] temurin-bin-25: 25.0.4.1+1 -> 25.0.5.1+2 on remaining platforms
Date: Fri, 25 Dec 2026 05:24:46 +0000
Message-ID: <607129.patch.a451193c2e7e@nixpkgs.nixlore.dev>
In-Reply-To: <607129@nixpkgs.nixlore.dev>
References: <607129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607129/commits/a451193c2e7e8f9638e436ca0e235e61ec518672
X-GitHub-Login: ktham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.2)
---
 .../compilers/temurin-bin/sources.json        | 144 +++++++++---------
 1 file changed, 72 insertions(+), 72 deletions(-)

diff --git a/pkgs/development/compilers/temurin-bin/sources.json b/pkgs/development/compilers/temurin-bin/sources.json
index 7cf038c562b3..07a58a51204e 100644
--- a/pkgs/development/compilers/temurin-bin/sources.json
+++ b/pkgs/development/compilers/temurin-bin/sources.json
@@ -40,18 +40,18 @@
         },
         "openjdk25": {
           "aarch64": {
-            "build": "1",
-            "sha256": "8d19373d427017d86ac87cf6a47ba49746be864832f60b52b7e3b1531c6b2cb8",
-            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.4.1%2B1/OpenJDK25U-jdk_aarch64_alpine-linux_hotspot_25.0.4.1_1.tar.gz",
-            "version": "25.0.4"
+            "build": "2",
+            "sha256": "0501ef55ea9ec19b14987def7a73e044cd1748f7f3b97237b49007d387a84a1a",
+            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.5.1%2B2/OpenJDK25U-jdk_aarch64_alpine-linux_hotspot_25.0.5.1_2.tar.gz",
+            "version": "25.0.5.1"
           },
           "packageType": "jdk",
           "vmType": "hotspot",
           "x86_64": {
-            "build": "1",
-            "sha256": "f18648ee5ce45261f50dc9493fdae7ddebaa2a7a857cafda3e2a448a79c03dee",
-            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.4.1%2B1/OpenJDK25U-jdk_x64_alpine-linux_hotspot_25.0.4.1_1.tar.gz",
-            "version": "25.0.4"
+            "build": "2",
+            "sha256": "dbd75c6332ad995d20b6e25624b84652ef332d6babee4e9ddac3f36ee38d57be",
+            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.5.1%2B2/OpenJDK25U-jdk_x64_alpine-linux_hotspot_25.0.5.1_2.tar.gz",
+            "version": "25.0.5.1"
           }
         },
         "openjdk26": {
@@ -100,18 +100,18 @@
       "jmods": {
         "openjdk25": {
           "aarch64": {
-            "build": "1",
-            "sha256": "b3c364e085bcbd0511aa09998adeeb13ad15b6ae7fd67bd537e8835490846f45",
-            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.4.1%2B1/OpenJDK25U-jmods_aarch64_alpine-linux_hotspot_25.0.4.1_1.tar.gz",
-            "version": "25.0.4"
+            "build": "2",
+            "sha256": "09ee8c667897317df61699d4de554c2a8527e1bcc1cffe11bd8135bb33a216c5",
+            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.5.1%2B2/OpenJDK25U-jmods_aarch64_alpine-linux_hotspot_25.0.5.1_2.tar.gz",
+            "version": "25.0.5.1"
           },
           "packageType": "jmods",
           "vmType": "hotspot",
           "x86_64": {
-            "build": "1",
-            "sha256": "a1f6aedda39de5f55a4a600dfb1af1456e780d2a3fb672a51f5d9d57fa227257",
-            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.4.1%2B1/OpenJDK25U-jmods_x64_alpine-linux_hotspot_25.0.4.1_1.tar.gz",
-            "version": "25.0.4"
+            "build": "2",
+            "sha256": "607358b33b3c52aa4b73194c590ecf1481a2148ddd1f5bc643f70310db7777d0",
+            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.5.1%2B2/OpenJDK25U-jmods_x64_alpine-linux_hotspot_25.0.5.1_2.tar.gz",
+            "version": "25.0.5.1"
           }
         },
         "openjdk26": {
@@ -186,18 +186,18 @@
         },
         "openjdk25": {
           "aarch64": {
-            "build": "1",
-            "sha256": "0200539904de3669dce5c435aa1ef71f530325d6461c76d85fe90d5424e4974e",
-            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.4.1%2B1/OpenJDK25U-jre_aarch64_alpine-linux_hotspot_25.0.4.1_1.tar.gz",
-            "version": "25.0.4"
+            "build": "2",
+            "sha256": "2d50e05c4120fb1f35ced1a3cc53aa83040e5732c4e5955461cf2749db69cc2f",
+            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.5.1%2B2/OpenJDK25U-jre_aarch64_alpine-linux_hotspot_25.0.5.1_2.tar.gz",
+            "version": "25.0.5.1"
           },
           "packageType": "jre",
           "vmType": "hotspot",
           "x86_64": {
-            "build": "1",
-            "sha256": "cde9e39d32cab07722cb3218d91980091012f16333f8a298c40896cd05e2ffea",
-            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.4.1%2B1/OpenJDK25U-jre_x64_alpine-linux_hotspot_25.0.4.1_1.tar.gz",
-            "version": "25.0.4"
+            "build": "2",
+            "sha256": "b3d29ef8453da5e29c86b1ae08d8ed2a02597782b4ab5637e87f87b6bcc4cba9",
+            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.5.1%2B2/OpenJDK25U-jre_x64_alpine-linux_hotspot_25.0.5.1_2.tar.gz",
+            "version": "25.0.5.1"
           }
         },
         "openjdk26": {
@@ -350,23 +350,23 @@
         },
         "openjdk25": {
           "aarch64": {
-            "build": "1",
-            "sha256": "69df11a02cfa3ef7d7ca645e03edce6778ec090e100f6ae2b42097865730ac52",
-            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.4.1%2B1/OpenJDK25U-jdk_aarch64_linux_hotspot_25.0.4.1_1.tar.gz",
-            "version": "25.0.4"
+            "build": "2",
+            "sha256": "c37879e0d08eeb1baa69fcbb7758cd455b7b1c0ceab1e2a136ccb1713c530984",
+            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.5.1%2B2/OpenJDK25U-jdk_aarch64_linux_hotspot_25.0.5.1_2.tar.gz",
+            "version": "25.0.5.1"
           },
           "packageType": "jdk",
           "powerpc64le": {
-            "build": "1",
-            "sha256": "b508ca140557322c73da4278d21004b22480b894ffdc67a8795d7814afd8775c",
-            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.4.1%2B1/OpenJDK25U-jdk_ppc64le_linux_hotspot_25.0.4.1_1.tar.gz",
-            "version": "25.0.4"
+            "build": "2",
+            "sha256": "cfffd074eb1fb7a7b38cae9341363c1c35094a5b5f7d49c08b406159dae65872",
+            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.5.1%2B2/OpenJDK25U-jdk_ppc64le_linux_hotspot_25.0.5.1_2.tar.gz",
+            "version": "25.0.5.1"
           },
           "riscv64": {
-            "build": "1",
-            "sha256": "8dbef2b12ceaecec9b5f00d7f568309b7e3525137777736abfc65900c054ccf9",
-            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.4.1%2B1/OpenJDK25U-jdk_riscv64_linux_hotspot_25.0.4.1_1.tar.gz",
-            "version": "25.0.4"
+            "build": "2",
+            "sha256": "9da409a595a4ff2ea1159b61a3380b9c3926527a9cecf57220fd621b86150cea",
+            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.5.1%2B2/OpenJDK25U-jdk_riscv64_linux_hotspot_25.0.5.1_2.tar.gz",
+            "version": "25.0.5.1"
           },
           "vmType": "hotspot",
           "x86_64": {
@@ -464,23 +464,23 @@
       "jmods": {
         "openjdk25": {
           "aarch64": {
-            "build": "1",
-            "sha256": "ffd6173fa4cb625b1649f68d9ca260ca5319c312a45d1cd5781664253d249b81",
-            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.4.1%2B1/OpenJDK25U-jmods_aarch64_linux_hotspot_25.0.4.1_1.tar.gz",
-            "version": "25.0.4"
+            "build": "2",
+            "sha256": "f82ed3990f3921f04936727c65943f4ee76a9aefca246d49e9fe9990f1187f41",
+            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.5.1%2B2/OpenJDK25U-jmods_aarch64_linux_hotspot_25.0.5.1_2.tar.gz",
+            "version": "25.0.5.1"
           },
           "packageType": "jmods",
           "powerpc64le": {
-            "build": "1",
-            "sha256": "741195678997234c711a43f55c10f9e316099ec199637333d58be960e5e63f30",
-            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.4.1%2B1/OpenJDK25U-jmods_ppc64le_linux_hotspot_25.0.4.1_1.tar.gz",
-            "version": "25.0.4"
+            "build": "2",
+            "sha256": "701fd74143499b0f18c2c76a4524e9d6428069c112edb78afb0d2661a528edf9",
+            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.5.1%2B2/OpenJDK25U-jmods_ppc64le_linux_hotspot_25.0.5.1_2.tar.gz",
+            "version": "25.0.5.1"
           },
           "riscv64": {
-            "build": "1",
-            "sha256": "38831323d381ff969b19f38a32a35c0a1a151ee247a88705b2c9967765a08abc",
-            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.4.1%2B1/OpenJDK25U-jmods_riscv64_linux_hotspot_25.0.4.1_1.tar.gz",
-            "version": "25.0.4"
+            "build": "2",
+            "sha256": "803f852dccf1e919e21e8d5db5ed21a00b166c53824b5080b382147be664f721",
+            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.5.1%2B2/OpenJDK25U-jmods_riscv64_linux_hotspot_25.0.5.1_2.tar.gz",
+            "version": "25.0.5.1"
           },
           "vmType": "hotspot",
           "x86_64": {
@@ -646,23 +646,23 @@
         },
         "openjdk25": {
           "aarch64": {
-            "build": "1",
-            "sha256": "34828cbb93ed31c281c84ecb31ddab655d11a802f263c1fc019d42e9e0230fed",
-            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.4.1%2B1/OpenJDK25U-jre_aarch64_linux_hotspot_25.0.4.1_1.tar.gz",
-            "version": "25.0.4"
+            "build": "2",
+            "sha256": "c6161dcfb365024fbfbcda265343d562d6f821c78dd8e7aeaeaf294893f6ff8b",
+            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.5.1%2B2/OpenJDK25U-jre_aarch64_linux_hotspot_25.0.5.1_2.tar.gz",
+            "version": "25.0.5.1"
           },
           "packageType": "jre",
           "powerpc64le": {
-            "build": "1",
-            "sha256": "4ab6eca3e092fd63afe8f34b119f169fd434a080c96f8d37f46687389518c4c5",
-            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.4.1%2B1/OpenJDK25U-jre_ppc64le_linux_hotspot_25.0.4.1_1.tar.gz",
-            "version": "25.0.4"
+            "build": "2",
+            "sha256": "cd4e122c3d32cf0d4a19cf283ab06a99a0bf6694b7d11444c0ea046aaa17faa7",
+            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.5.1%2B2/OpenJDK25U-jre_ppc64le_linux_hotspot_25.0.5.1_2.tar.gz",
+            "version": "25.0.5.1"
           },
           "riscv64": {
-            "build": "1",
-            "sha256": "dcf12c8c5e0b49bbae7978f42ca6671e10671db7509f406a0f0e65e3b3dc65a9",
-            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.4.1%2B1/OpenJDK25U-jre_riscv64_linux_hotspot_25.0.4.1_1.tar.gz",
-            "version": "25.0.4"
+            "build": "2",
+            "sha256": "0748da253ca1ed7a936d7149a553809217ae6e32f863047a258beb8bd44a4b70",
+            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.5.1%2B2/OpenJDK25U-jre_riscv64_linux_hotspot_25.0.5.1_2.tar.gz",
+            "version": "25.0.5.1"
           },
           "vmType": "hotspot",
           "x86_64": {
@@ -818,10 +818,10 @@
           "packageType": "jdk",
           "vmType": "hotspot",
           "x86_64": {
-            "build": "1",
-            "sha256": "e6229d9504f7922053ab31821b9e6bee8761daf7b026a3476d1a027563009880",
-            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.4.1%2B1/OpenJDK25U-jdk_x64_mac_hotspot_25.0.4.1_1.tar.gz",
-            "version": "25.0.4"
+            "build": "2",
+            "sha256": "b4b96fb7b9babd1b4faab1238e1835d0d7dd77b0690d220643c749a9ac00db36",
+            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.5.1%2B2/OpenJDK25U-jdk_x64_mac_hotspot_25.0.5.1_2.tar.gz",
+            "version": "25.0.5.1"
           }
         },
         "openjdk26": {
@@ -872,10 +872,10 @@
           "packageType": "jmods",
           "vmType": "hotspot",
           "x86_64": {
-            "build": "1",
-            "sha256": "340589fb77ddd796a042fc6542e4c5964ba0e83f8f9f0de6cb0498a61284f185",
-            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.4.1%2B1/OpenJDK25U-jmods_x64_mac_hotspot_25.0.4.1_1.tar.gz",
-            "version": "25.0.4"
+            "build": "2",
+            "sha256": "e6bed093f82af7f89f010e2845a7ebb12659cd795495be342a546eccf157d3b8",
+            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.5.1%2B2/OpenJDK25U-jmods_x64_mac_hotspot_25.0.5.1_2.tar.gz",
+            "version": "25.0.5.1"
           }
         },
         "openjdk26": {
@@ -964,10 +964,10 @@
           "packageType": "jre",
           "vmType": "hotspot",
           "x86_64": {
-            "build": "1",
-            "sha256": "099cbc182af99ab454991a4230f0bdbf2b2ee3f61ce462d637aceaa12709380d",
-            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.4.1%2B1/OpenJDK25U-jre_x64_mac_hotspot_25.0.4.1_1.tar.gz",
-            "version": "25.0.4"
+            "build": "2",
+            "sha256": "fac7e81bba96b45cfc3381dbc8bbca6ffd129e3e30aed70493245b61dde7d639",
+            "url": "https://github.com/adoptium/temurin25-binaries/releases/download/jdk-25.0.5.1%2B2/OpenJDK25U-jre_x64_mac_hotspot_25.0.5.1_2.tar.gz",
+            "version": "25.0.5.1"
           }
         },
         "openjdk26": {
