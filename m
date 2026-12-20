From: "rorosen" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rke2_1_35: 1.35.11+rke2r1 -> 1.35.12+rke2r1
Date: Sun, 20 Dec 2026 22:04:12 +0000
Message-ID: <605238.patch.9db1b4cc2e71@nixpkgs.nixlore.dev>
In-Reply-To: <605238@nixpkgs.nixlore.dev>
References: <605238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605238/commits/9db1b4cc2e715855b9d117991b5a2f8bb5fb1c39
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rancher/rke2/releases/tag/v1.35.12%2Brke2r1
---
 .../cluster/rke2/1_35/images-versions.json    | 134 +++++++++---------
 .../networking/cluster/rke2/1_35/versions.nix |  18 +--
 2 files changed, 76 insertions(+), 76 deletions(-)

diff --git a/pkgs/applications/networking/cluster/rke2/1_35/images-versions.json b/pkgs/applications/networking/cluster/rke2/1_35/images-versions.json
index eebe0ac668a9..66b97b6ce645 100644
--- a/pkgs/applications/networking/cluster/rke2/1_35/images-versions.json
+++ b/pkgs/applications/networking/cluster/rke2/1_35/images-versions.json
@@ -1,138 +1,138 @@
 {
   "images-calico-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-calico.linux-amd64.tar.gz",
-    "sha256": "8bf6f609a358f1ad33c1b7f3f085481ea67962ee309b6f12226011a2459b9233"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-calico.linux-amd64.tar.gz",
+    "sha256": "d2861d143fb47a94d75591b71ddb95bcf8060bd1326c51223a9e4835cb63043d"
   },
   "images-calico-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-calico.linux-amd64.tar.zst",
-    "sha256": "dd2addf31430e11e0bf3ad89af87bd992b1ba319f2abb67eed609f3c8a13bf42"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-calico.linux-amd64.tar.zst",
+    "sha256": "014ec0a1cd909b65b5286291ed29ead823d2edd20dd15707351f410c116e649a"
   },
   "images-calico-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-calico.linux-arm64.tar.gz",
-    "sha256": "6379eef88da3bd08f72a9dae7addf84ae832a6dcd74086f3813659042722a900"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-calico.linux-arm64.tar.gz",
+    "sha256": "79f74b5be26d529e0e17040105cea11d52e0fb1f7e46a8c0b25128d6a3215f81"
   },
   "images-calico-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-calico.linux-arm64.tar.zst",
-    "sha256": "ec646d0ab69808b9ab1b0a627fad2cdf91e1d82c1f9281ce1d73ac314fc0c4c8"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-calico.linux-arm64.tar.zst",
+    "sha256": "1a2ed9f37befbc46e138113797c786994f8d71409bc193efdd7820b2df21f567"
   },
   "images-canal-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-canal.linux-amd64.tar.gz",
-    "sha256": "9a4d81c2ed6869f48c073aad610a9235ad8b732ef15b63c727262e042825c7a8"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-canal.linux-amd64.tar.gz",
+    "sha256": "6895377a55410745d82c07a8ed09a645953ed99aee223d68dfcb56704f5bed1f"
   },
   "images-canal-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-canal.linux-amd64.tar.zst",
-    "sha256": "bb5488c13ee3cda3ce5161a6da36ac6c4935293d0ed79c215700c73c6a149fc9"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-canal.linux-amd64.tar.zst",
+    "sha256": "5980d7011816529307a1b73dffd041128a632ca6d3586cab7657b850f59e8132"
   },
   "images-canal-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-canal.linux-arm64.tar.gz",
-    "sha256": "80bf933533c2295fd3ce892e1b7a4a1d348de367d963f03537e31fcf71752309"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-canal.linux-arm64.tar.gz",
+    "sha256": "92eb598d32ff53cdd3ccbbc9529f4b62d81444837282c62b62460bfaae5e1376"
   },
   "images-canal-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-canal.linux-arm64.tar.zst",
-    "sha256": "322e131be055d81721a61b515fda44aa55804b4fbd24de0858119c9f05d7e730"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-canal.linux-arm64.tar.zst",
+    "sha256": "9f92ea0bb544730ee878d06bd02030143ccedceaaf78452eb9f8efe6bcaa0914"
   },
   "images-cilium-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-cilium.linux-amd64.tar.gz",
-    "sha256": "9f5cb1202b52da2f0d96818948703e6354fbe5dd9c4931be6e8dd25893efda32"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-cilium.linux-amd64.tar.gz",
+    "sha256": "075a7c48ed7d9c8752c8d6e8ce7a2021fb61561456bbfee886149150c2a22d57"
   },
   "images-cilium-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-cilium.linux-amd64.tar.zst",
-    "sha256": "41ebdaa40b62f0a503587fa819dd6f3c6f0949e4c406330b07fca5ada2fa1c0c"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-cilium.linux-amd64.tar.zst",
+    "sha256": "8717e81a771ff1ab5cf9fcbe729995681408c3798e10f45080460bdcbe86dc62"
   },
   "images-cilium-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-cilium.linux-arm64.tar.gz",
-    "sha256": "cbc77ef4104c5d2b5f22e0f0af9b6a51691f1deb701325d6185985776a092f54"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-cilium.linux-arm64.tar.gz",
+    "sha256": "cef0ea00570c6bb4611c98780d941b7d0b99c96340bf9cb154d3a87240f97d15"
   },
   "images-cilium-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-cilium.linux-arm64.tar.zst",
-    "sha256": "dfc986d9305945d618f29f8ee945f85c8972c195bdf6ce82e6f14387f24d9af2"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-cilium.linux-arm64.tar.zst",
+    "sha256": "cdc422796bac082be4202792ca144da12bb360718ee080c9ad2296b7ab2b39d2"
   },
   "images-core-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-core.linux-amd64.tar.gz",
-    "sha256": "8d944ec9cba3a07431363eea14052e7179dfe86d2cb7a1576b4581da2337166b"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-core.linux-amd64.tar.gz",
+    "sha256": "e251c66331a742a896399ba47b1c48c5c9f76d6f725de05e4c3de43ba154cf92"
   },
   "images-core-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-core.linux-amd64.tar.zst",
-    "sha256": "47336e241b70a47378115157e036308f1f29eab0b4200b84ec3a9a6cc1759a57"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-core.linux-amd64.tar.zst",
+    "sha256": "7fb1d0ed3c57d5f1333e72fc6769a767fa7c3fb3f323b7c0b437ec5ad43aee45"
   },
   "images-core-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-core.linux-arm64.tar.gz",
-    "sha256": "f9678991ce1b7ec11c8e37227cc76d0978131a395d678f76f51de18e51bd000c"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-core.linux-arm64.tar.gz",
+    "sha256": "6932cb70767fa295a3121d5fb0b58ae38ced2c022182875c50f5c7eb57375e67"
   },
   "images-core-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-core.linux-arm64.tar.zst",
-    "sha256": "c923e05ec3b57de2de721e9b048671685e2a9fd9df6cbbfa0367b3cd92a1414c"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-core.linux-arm64.tar.zst",
+    "sha256": "73629b93ef7aefccbaf314c794ab53c8150e068925a07a0f902531ca3e4b4f63"
   },
   "images-flannel-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-flannel.linux-amd64.tar.gz",
-    "sha256": "b7fc8903dc30720f8834a6854247037736392eb3159bc55198a0478663208739"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-flannel.linux-amd64.tar.gz",
+    "sha256": "0be8f1d1a05036af86235ec6b33f87b1befac1f117f783c0140aa1d49e370b65"
   },
   "images-flannel-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-flannel.linux-amd64.tar.zst",
-    "sha256": "4ab50d20d40120ebc5633e9972f10b724e3ab5ede6d328c852be169c0c220c98"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-flannel.linux-amd64.tar.zst",
+    "sha256": "c8a4ef9f33d2f6093ed40bf5e84f166e467d4deb17ea0559bd6ed2e65dc25f71"
   },
   "images-flannel-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-flannel.linux-arm64.tar.gz",
-    "sha256": "1bf7a291d2f7f73adb000e06b4789adda7188ae9b7e90adcb299f04bafbf33df"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-flannel.linux-arm64.tar.gz",
+    "sha256": "e64d3bee2e253873a02d9b3377425462e23a6f75aed54a269984b9e020a1d9c5"
   },
   "images-flannel-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-flannel.linux-arm64.tar.zst",
-    "sha256": "5ac2f35194f8eb14c87ba77215442ab7a43564a10d53dff564ec0c9b31eb1557"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-flannel.linux-arm64.tar.zst",
+    "sha256": "975dbaf8f20695559e7708c9edc54b565e1f231f8c06acf9f1f9b5460df5aaa5"
   },
   "images-harvester-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-harvester.linux-amd64.tar.gz",
-    "sha256": "2494c23d8f9d806187e8dea3920513649466f95960853b613ac7122fccacb943"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-harvester.linux-amd64.tar.gz",
+    "sha256": "00ae7607ac94d296e7245e6e2c97798f59f18051e8c2b2f4bf02a189cff41dc5"
   },
   "images-harvester-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-harvester.linux-amd64.tar.zst",
-    "sha256": "a7c74587082256dd61559f24b6640cd9f689b2c4eb3b14371dd47857da98479e"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-harvester.linux-amd64.tar.zst",
+    "sha256": "85f5d99a1a0f63513831e8a5e1a95a06201b4b007ef87589fc3658ed6dd8e8e6"
   },
   "images-harvester-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-harvester.linux-arm64.tar.gz",
-    "sha256": "bd2cf58ae151806082ea6c71b1aecc1b233b6d0c3fb55adc1819cf744cc08b86"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-harvester.linux-arm64.tar.gz",
+    "sha256": "fd1761f7ed23970323aae49edaf29982da48d976c0f50ba48aaba5803ebeff69"
   },
   "images-harvester-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-harvester.linux-arm64.tar.zst",
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-harvester.linux-arm64.tar.zst",
     "sha256": "e01e287db28a4d1bf6392d1332ff16f5d8132dfecf42d25134320ab001ca4654"
   },
   "images-multus-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-multus.linux-amd64.tar.gz",
-    "sha256": "6dfdd64223cb66e4a4fab96229efffca1f1b88b7ab23851cc1e162156b9b409d"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-multus.linux-amd64.tar.gz",
+    "sha256": "a33ff3c3c473a1e513cd45ca1b1e44a42affd4b7a2594cf2308cc85ef8d86a7f"
   },
   "images-multus-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-multus.linux-amd64.tar.zst",
-    "sha256": "647ffacca677502e21d99a83cddb8cac9f0aa55708ef9bf165dda892d35f0a94"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-multus.linux-amd64.tar.zst",
+    "sha256": "30ec99b7ab7400744506fb11caad4252e1457e20595a9bd89225a3fe7904d582"
   },
   "images-multus-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-multus.linux-arm64.tar.gz",
-    "sha256": "5f0678bfdcc8d7f1925da1b6ec2308c96a91a50f7d46c9a5b021cca78bb5f910"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-multus.linux-arm64.tar.gz",
+    "sha256": "ce74b45832d999393fb4922b13b3508169691cecdb9f2f5d66cf2025a0e06892"
   },
   "images-multus-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-multus.linux-arm64.tar.zst",
-    "sha256": "5fc751d1f26706c9620e45bd4cf2f1bec547bbe40dc04228f312863d5a5cc746"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-multus.linux-arm64.tar.zst",
+    "sha256": "55a930813b5d6149b2208e4d769798908f1186f7ce71b763642e78e5aefa1c71"
   },
   "images-traefik-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-traefik.linux-amd64.tar.gz",
-    "sha256": "2fe08a1cdad289d983c099ba8890fa25e7855a9aa78ff4bd6a9929912b94ad00"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-traefik.linux-amd64.tar.gz",
+    "sha256": "66e228cbc63a031ee8965f2875a2a8d9fa870255f925db10ac6a41261c4d959b"
   },
   "images-traefik-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-traefik.linux-amd64.tar.zst",
-    "sha256": "ce2a4552afb7cdf85d89b92fe1294c6a068f812f0a26972fb533f7f261f8b806"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-traefik.linux-amd64.tar.zst",
+    "sha256": "8fda89620a7f025d5a50bbfadba403d632a91cea2bd82829d77b5a2ccea81419"
   },
   "images-traefik-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-traefik.linux-arm64.tar.gz",
-    "sha256": "fe8d5f0f3bba53406a14ca47372a06815c622907fbe60eb63dfe8f0d8a289177"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-traefik.linux-arm64.tar.gz",
+    "sha256": "525f358887b10257d32fc70dedb36193c04bed8f08e334f78de23cd7a5ed3c14"
   },
   "images-traefik-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-traefik.linux-arm64.tar.zst",
-    "sha256": "6ad3c1540c336ff9df02828805e3c66cf7d7547c787aeb820f0a12418e31b63e"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-traefik.linux-arm64.tar.zst",
+    "sha256": "f2b3002a0c6d7cebebe47e15d7ae3d848bf6c23f6810883c6064bb59ad068d21"
   },
   "images-vsphere-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.gz",
-    "sha256": "d37d1cfb6d3de88d8c488d228628ad62ae59da3fb726c96272b95dc901b5060d"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.gz",
+    "sha256": "6f80ba1bfa93b24163d930b1be7c6720c7e3eca16b2e84867205a954be09b99f"
   },
   "images-vsphere-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.zst",
-    "sha256": "8946a0a95413b7fb183d0e06d6ddd8315f798c1104e73ee0a375f6a5d7232baa"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.zst",
+    "sha256": "58718494224a5368800a288cca65a47508277a5860d163f75ad8b7c249018ad0"
   }
 }
diff --git a/pkgs/applications/networking/cluster/rke2/1_35/versions.nix b/pkgs/applications/networking/cluster/rke2/1_35/versions.nix
index b3d84b82412e..6a7781518cfd 100644
--- a/pkgs/applications/networking/cluster/rke2/1_35/versions.nix
+++ b/pkgs/applications/networking/cluster/rke2/1_35/versions.nix
@@ -1,13 +1,13 @@
 {
-  rke2Version = "1.35.11+rke2r1";
-  rke2Commit = "4039ff3c65203145ba75efebddbbbb2149eaba8c";
-  rke2TarballHash = "sha256-cvb+cx1tQuOU1VsCUOiO9KQEet4pw2NcUitFlmrTz14=";
-  rke2VendorHash = "sha256-H34lZD6FTaKMjhzWG40u9TrHFCY2RgoqnG7gxaxZBpc=";
-  k8sImageTag = "v1.35.11-rke2r1-build20261125";
-  etcdVersion = "v3.6.14-k3s3-build20261127";
+  rke2Version = "1.35.12+rke2r1";
+  rke2Commit = "bebfe41adaad39b0b0d1ceb3a7a8a7779a959d32";
+  rke2TarballHash = "sha256-H3SBHUnIIXKHXqYXXuYJeQDWuSVs5tRWoy/l8LQ9JR8=";
+  rke2VendorHash = "sha256-SSozXifHVWzwflpTGrWXEvsZOKcy1SOjqPykB9qlhOk=";
+  k8sImageTag = "v1.35.12-rke2r1-build20261209";
+  etcdVersion = "v3.6.17-k3s1-build20261210";
   pauseVersion = "3.10.2";
-  ccmVersion = "v1.35-r2-build20261130";
-  dockerizedVersion = "v1.35.11-rke2r1";
-  helmJobVersion = "v0.14.0-build20261117";
+  ccmVersion = "v1.35-r3-build20261210";
+  dockerizedVersion = "v1.35.12-rke2r1";
+  helmJobVersion = "v0.14.2-build20261207";
   imagesVersions = with builtins; fromJSON (readFile ./images-versions.json);
 }
