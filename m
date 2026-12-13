From: "rorosen" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] rke2_1_35: 1.35.10+rke2r1 -> 1.35.11+rke2r1
Date: Sun, 13 Dec 2026 16:25:54 +0000
Message-ID: <601916.patch.31d82cbf1b7d@nixpkgs.nixlore.dev>
In-Reply-To: <601916@nixpkgs.nixlore.dev>
References: <601916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601916/commits/31d82cbf1b7d7400d1e884d288380ae87d163bad
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cluster/rke2/1_35/images-versions.json    | 136 +++++++++---------
 .../networking/cluster/rke2/1_35/versions.nix |  18 +--
 2 files changed, 77 insertions(+), 77 deletions(-)

diff --git a/pkgs/applications/networking/cluster/rke2/1_35/images-versions.json b/pkgs/applications/networking/cluster/rke2/1_35/images-versions.json
index 1b34c2da9712..eebe0ac668a9 100644
--- a/pkgs/applications/networking/cluster/rke2/1_35/images-versions.json
+++ b/pkgs/applications/networking/cluster/rke2/1_35/images-versions.json
@@ -1,138 +1,138 @@
 {
   "images-calico-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-calico.linux-amd64.tar.gz",
-    "sha256": "d071a84b4472623c21bc817482b43a5c6b4fa9c030138f51d6e70a13af8de118"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-calico.linux-amd64.tar.gz",
+    "sha256": "8bf6f609a358f1ad33c1b7f3f085481ea67962ee309b6f12226011a2459b9233"
   },
   "images-calico-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-calico.linux-amd64.tar.zst",
-    "sha256": "26ea53c369e2ec77bd6f1b6e77cd5db17a5d8970387bbecdd46fe4cfd5c795a6"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-calico.linux-amd64.tar.zst",
+    "sha256": "dd2addf31430e11e0bf3ad89af87bd992b1ba319f2abb67eed609f3c8a13bf42"
   },
   "images-calico-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-calico.linux-arm64.tar.gz",
-    "sha256": "d580b881a9d009ea202c9797414eec5d275f00caf4a6296c07bbf7b8c147332e"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-calico.linux-arm64.tar.gz",
+    "sha256": "6379eef88da3bd08f72a9dae7addf84ae832a6dcd74086f3813659042722a900"
   },
   "images-calico-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-calico.linux-arm64.tar.zst",
-    "sha256": "4132d418b98f6d10e7c3a5e11ac7c2a0554ee69b682ece32f801fb1f4c378578"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-calico.linux-arm64.tar.zst",
+    "sha256": "ec646d0ab69808b9ab1b0a627fad2cdf91e1d82c1f9281ce1d73ac314fc0c4c8"
   },
   "images-canal-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-canal.linux-amd64.tar.gz",
-    "sha256": "e86dfe169e85e9615dbaf339447aca12a009278414e9379bca5393bf4b367634"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-canal.linux-amd64.tar.gz",
+    "sha256": "9a4d81c2ed6869f48c073aad610a9235ad8b732ef15b63c727262e042825c7a8"
   },
   "images-canal-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-canal.linux-amd64.tar.zst",
-    "sha256": "18728448092a4578358910a818ad10f9eb3c1f2e45abd1cdc301633c2d011ee6"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-canal.linux-amd64.tar.zst",
+    "sha256": "bb5488c13ee3cda3ce5161a6da36ac6c4935293d0ed79c215700c73c6a149fc9"
   },
   "images-canal-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-canal.linux-arm64.tar.gz",
-    "sha256": "41cadc54e7ac243301d838ef94a692193b695e9096151487e9a2666787932514"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-canal.linux-arm64.tar.gz",
+    "sha256": "80bf933533c2295fd3ce892e1b7a4a1d348de367d963f03537e31fcf71752309"
   },
   "images-canal-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-canal.linux-arm64.tar.zst",
-    "sha256": "deb2e4bce4613633897bf4fd41c0941bc73dfee195f04aad96d138a1d186c537"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-canal.linux-arm64.tar.zst",
+    "sha256": "322e131be055d81721a61b515fda44aa55804b4fbd24de0858119c9f05d7e730"
   },
   "images-cilium-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-cilium.linux-amd64.tar.gz",
-    "sha256": "2211540b3c4fdfb2707e87c1efd257377b0478bd1087e4e4fd1b7bcd6f8d548b"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-cilium.linux-amd64.tar.gz",
+    "sha256": "9f5cb1202b52da2f0d96818948703e6354fbe5dd9c4931be6e8dd25893efda32"
   },
   "images-cilium-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-cilium.linux-amd64.tar.zst",
-    "sha256": "3f00203a7cda871f39332da93d0c0819d3e66af13de1b7a5cee9c3eda115376f"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-cilium.linux-amd64.tar.zst",
+    "sha256": "41ebdaa40b62f0a503587fa819dd6f3c6f0949e4c406330b07fca5ada2fa1c0c"
   },
   "images-cilium-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-cilium.linux-arm64.tar.gz",
-    "sha256": "0ca20876d0c543bd3008ef0c3c90178945693a8708326125800d2c9498b39ca7"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-cilium.linux-arm64.tar.gz",
+    "sha256": "cbc77ef4104c5d2b5f22e0f0af9b6a51691f1deb701325d6185985776a092f54"
   },
   "images-cilium-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-cilium.linux-arm64.tar.zst",
-    "sha256": "8053bfddc3f6074b360f77e6b33d2ccf763d1da5237994acbd4b9ddfa81335ec"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-cilium.linux-arm64.tar.zst",
+    "sha256": "dfc986d9305945d618f29f8ee945f85c8972c195bdf6ce82e6f14387f24d9af2"
   },
   "images-core-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-core.linux-amd64.tar.gz",
-    "sha256": "9a47a1ad7249cd4d23877de71a48687906ce64581ee36aa598e37c2d35861e27"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-core.linux-amd64.tar.gz",
+    "sha256": "8d944ec9cba3a07431363eea14052e7179dfe86d2cb7a1576b4581da2337166b"
   },
   "images-core-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-core.linux-amd64.tar.zst",
-    "sha256": "d7034f420d00b017ce5d3d390369cd3a9732c80aa411f90fa3ea2d73580c36a7"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-core.linux-amd64.tar.zst",
+    "sha256": "47336e241b70a47378115157e036308f1f29eab0b4200b84ec3a9a6cc1759a57"
   },
   "images-core-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-core.linux-arm64.tar.gz",
-    "sha256": "01cb732535928dd0846cd7ef2c4f81f26f2c1648cb7b99f9af4b5e916f800358"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-core.linux-arm64.tar.gz",
+    "sha256": "f9678991ce1b7ec11c8e37227cc76d0978131a395d678f76f51de18e51bd000c"
   },
   "images-core-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-core.linux-arm64.tar.zst",
-    "sha256": "ae51c7da470d33143ac56ae233fdd382022456ac3ff3501ac23a33aad306281e"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-core.linux-arm64.tar.zst",
+    "sha256": "c923e05ec3b57de2de721e9b048671685e2a9fd9df6cbbfa0367b3cd92a1414c"
   },
   "images-flannel-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-flannel.linux-amd64.tar.gz",
-    "sha256": "f17ec1cad3eec69854cc74edfdb14f8d4b918901db307154df1b563eb47c8614"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-flannel.linux-amd64.tar.gz",
+    "sha256": "b7fc8903dc30720f8834a6854247037736392eb3159bc55198a0478663208739"
   },
   "images-flannel-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-flannel.linux-amd64.tar.zst",
-    "sha256": "78e373b5ccadab4d3ee51716753e35c0e0fe19806a78e248cc9e060d4d2fc281"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-flannel.linux-amd64.tar.zst",
+    "sha256": "4ab50d20d40120ebc5633e9972f10b724e3ab5ede6d328c852be169c0c220c98"
   },
   "images-flannel-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-flannel.linux-arm64.tar.gz",
-    "sha256": "b683be99fefde19d31f47ae683112d21c5a2c5e235d9017881f7c0eee995d4bf"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-flannel.linux-arm64.tar.gz",
+    "sha256": "1bf7a291d2f7f73adb000e06b4789adda7188ae9b7e90adcb299f04bafbf33df"
   },
   "images-flannel-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-flannel.linux-arm64.tar.zst",
-    "sha256": "dbf281828ed91b662489575bbc1f4516b2ad2038faa269690d563f80e1011796"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-flannel.linux-arm64.tar.zst",
+    "sha256": "5ac2f35194f8eb14c87ba77215442ab7a43564a10d53dff564ec0c9b31eb1557"
   },
   "images-harvester-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-harvester.linux-amd64.tar.gz",
-    "sha256": "30cf69dd0e448378df01653e148a4682ba4c24badae48c43a4e45f43450a7d25"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-harvester.linux-amd64.tar.gz",
+    "sha256": "2494c23d8f9d806187e8dea3920513649466f95960853b613ac7122fccacb943"
   },
   "images-harvester-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-harvester.linux-amd64.tar.zst",
-    "sha256": "214f773d0650861e0498471e90c35eb645e94602a1fee4622dafdbbe2f345678"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-harvester.linux-amd64.tar.zst",
+    "sha256": "a7c74587082256dd61559f24b6640cd9f689b2c4eb3b14371dd47857da98479e"
   },
   "images-harvester-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-harvester.linux-arm64.tar.gz",
-    "sha256": "92ff0df225ef9fe79d545288f5126f0987586b78ab30dbea472b1c1dd56fba24"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-harvester.linux-arm64.tar.gz",
+    "sha256": "bd2cf58ae151806082ea6c71b1aecc1b233b6d0c3fb55adc1819cf744cc08b86"
   },
   "images-harvester-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-harvester.linux-arm64.tar.zst",
-    "sha256": "78335db1fe3c4484961614d333844459c1754e6c99a3a000e1ee0cc3a3ca74b5"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-harvester.linux-arm64.tar.zst",
+    "sha256": "e01e287db28a4d1bf6392d1332ff16f5d8132dfecf42d25134320ab001ca4654"
   },
   "images-multus-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-multus.linux-amd64.tar.gz",
-    "sha256": "cab33b350910876ddf760acaac0c38fee6958bf5810bddb8b532d9302c68c1e9"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-multus.linux-amd64.tar.gz",
+    "sha256": "6dfdd64223cb66e4a4fab96229efffca1f1b88b7ab23851cc1e162156b9b409d"
   },
   "images-multus-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-multus.linux-amd64.tar.zst",
-    "sha256": "f58f319b020fe305174d04bb97b8a700592ad7f49315d3c2d3213acf8d1605f5"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-multus.linux-amd64.tar.zst",
+    "sha256": "647ffacca677502e21d99a83cddb8cac9f0aa55708ef9bf165dda892d35f0a94"
   },
   "images-multus-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-multus.linux-arm64.tar.gz",
-    "sha256": "17f9cdd94e3ea2ce0d0b7b57f635835a890c8c26c0c577ac16c9da93ba61a906"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-multus.linux-arm64.tar.gz",
+    "sha256": "5f0678bfdcc8d7f1925da1b6ec2308c96a91a50f7d46c9a5b021cca78bb5f910"
   },
   "images-multus-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-multus.linux-arm64.tar.zst",
-    "sha256": "1595213fda79aebd1de53604edc42f49041ac85a13e24df46018ca13bec87b01"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-multus.linux-arm64.tar.zst",
+    "sha256": "5fc751d1f26706c9620e45bd4cf2f1bec547bbe40dc04228f312863d5a5cc746"
   },
   "images-traefik-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-traefik.linux-amd64.tar.gz",
-    "sha256": "56749f315bda980e07b32822c8da2d02ae0130ae180326e8b9ff77eb135b0b3a"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-traefik.linux-amd64.tar.gz",
+    "sha256": "2fe08a1cdad289d983c099ba8890fa25e7855a9aa78ff4bd6a9929912b94ad00"
   },
   "images-traefik-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-traefik.linux-amd64.tar.zst",
-    "sha256": "b0f3ecd052cc37a52bcd87ba22cd5bc3da3c1328800b3171d1f656c1b8da260e"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-traefik.linux-amd64.tar.zst",
+    "sha256": "ce2a4552afb7cdf85d89b92fe1294c6a068f812f0a26972fb533f7f261f8b806"
   },
   "images-traefik-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-traefik.linux-arm64.tar.gz",
-    "sha256": "5e8663e2406243f0b3be924c542ab41405a50af11c410b6eafcceeffb08bf725"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-traefik.linux-arm64.tar.gz",
+    "sha256": "fe8d5f0f3bba53406a14ca47372a06815c622907fbe60eb63dfe8f0d8a289177"
   },
   "images-traefik-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-traefik.linux-arm64.tar.zst",
-    "sha256": "159504ec178c580959e7e3bb4035c7cc6095a6d40da73f9d2ab9b59be54b74e3"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-traefik.linux-arm64.tar.zst",
+    "sha256": "6ad3c1540c336ff9df02828805e3c66cf7d7547c787aeb820f0a12418e31b63e"
   },
   "images-vsphere-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.gz",
-    "sha256": "6363acd7d92acf96824a7538593f06637bea43ff1e666e7171ccb64063e94f6f"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.gz",
+    "sha256": "d37d1cfb6d3de88d8c488d228628ad62ae59da3fb726c96272b95dc901b5060d"
   },
   "images-vsphere-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.zst",
-    "sha256": "efcc05738ddaa0debc5dda3b94dd13de61f00c33411dc70100fe76c132f0ad2b"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.11%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.zst",
+    "sha256": "8946a0a95413b7fb183d0e06d6ddd8315f798c1104e73ee0a375f6a5d7232baa"
   }
 }
diff --git a/pkgs/applications/networking/cluster/rke2/1_35/versions.nix b/pkgs/applications/networking/cluster/rke2/1_35/versions.nix
index ac9f16e9ee39..b3d84b82412e 100644
--- a/pkgs/applications/networking/cluster/rke2/1_35/versions.nix
+++ b/pkgs/applications/networking/cluster/rke2/1_35/versions.nix
@@ -1,13 +1,13 @@
 {
-  rke2Version = "1.35.10+rke2r1";
-  rke2Commit = "b9ef39138c61123c13e69d8e6a302435e42cfb5b";
-  rke2TarballHash = "sha256-FwdI03QYu/GIByySg2Bqluj3ISMV+cNrmeJ7nD0Emas=";
-  rke2VendorHash = "sha256-r42AILW5vwVLk1SL97OlqBgfVd99H8dX/uGlRT1NFtU=";
-  k8sImageTag = "v1.35.10-rke2r1-build20261029";
-  etcdVersion = "v3.6.14-k3s3-build20261020";
+  rke2Version = "1.35.11+rke2r1";
+  rke2Commit = "4039ff3c65203145ba75efebddbbbb2149eaba8c";
+  rke2TarballHash = "sha256-cvb+cx1tQuOU1VsCUOiO9KQEet4pw2NcUitFlmrTz14=";
+  rke2VendorHash = "sha256-H34lZD6FTaKMjhzWG40u9TrHFCY2RgoqnG7gxaxZBpc=";
+  k8sImageTag = "v1.35.11-rke2r1-build20261125";
+  etcdVersion = "v3.6.14-k3s3-build20261127";
   pauseVersion = "3.10.2";
-  ccmVersion = "v1.35.10-0.20261016153020-10a456cdc331-build20261021";
-  dockerizedVersion = "v1.35.10-rke2r1";
-  helmJobVersion = "v0.13.3-build20261021";
+  ccmVersion = "v1.35-r2-build20261130";
+  dockerizedVersion = "v1.35.11-rke2r1";
+  helmJobVersion = "v0.14.0-build20261117";
   imagesVersions = with builtins; fromJSON (readFile ./images-versions.json);
 }
