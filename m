From: "rorosen" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] rke2_1_35: 1.35.10+rke2r1 -> 1.35.12+rke2r1
Date: Mon, 28 Dec 2026 17:10:13 +0000
Message-ID: <608586.patch.c92fed6ad86d@nixpkgs.nixlore.dev>
In-Reply-To: <608586@nixpkgs.nixlore.dev>
References: <608586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608586/commits/c92fed6ad86d9f726a1abf8dc3d0960097b2eba5
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228171013.Uau0GSlpE5ote3vwcNTU2LdsiLeT3IiFEDpmA0C5b6o@z>

https://github.com/rancher/rke2/releases/tag/v1.35.12%2Brke2r1

Not-cherry-picked-because: 1.35.11+rke2r1 skipped on release-26.11
---
 .../cluster/rke2/1_35/images-versions.json    | 136 +++++++++---------
 .../networking/cluster/rke2/1_35/versions.nix |  18 +--
 2 files changed, 77 insertions(+), 77 deletions(-)

diff --git a/pkgs/applications/networking/cluster/rke2/1_35/images-versions.json b/pkgs/applications/networking/cluster/rke2/1_35/images-versions.json
index 1b34c2da9712..66b97b6ce645 100644
--- a/pkgs/applications/networking/cluster/rke2/1_35/images-versions.json
+++ b/pkgs/applications/networking/cluster/rke2/1_35/images-versions.json
@@ -1,138 +1,138 @@
 {
   "images-calico-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-calico.linux-amd64.tar.gz",
-    "sha256": "d071a84b4472623c21bc817482b43a5c6b4fa9c030138f51d6e70a13af8de118"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-calico.linux-amd64.tar.gz",
+    "sha256": "d2861d143fb47a94d75591b71ddb95bcf8060bd1326c51223a9e4835cb63043d"
   },
   "images-calico-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-calico.linux-amd64.tar.zst",
-    "sha256": "26ea53c369e2ec77bd6f1b6e77cd5db17a5d8970387bbecdd46fe4cfd5c795a6"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-calico.linux-amd64.tar.zst",
+    "sha256": "014ec0a1cd909b65b5286291ed29ead823d2edd20dd15707351f410c116e649a"
   },
   "images-calico-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-calico.linux-arm64.tar.gz",
-    "sha256": "d580b881a9d009ea202c9797414eec5d275f00caf4a6296c07bbf7b8c147332e"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-calico.linux-arm64.tar.gz",
+    "sha256": "79f74b5be26d529e0e17040105cea11d52e0fb1f7e46a8c0b25128d6a3215f81"
   },
   "images-calico-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-calico.linux-arm64.tar.zst",
-    "sha256": "4132d418b98f6d10e7c3a5e11ac7c2a0554ee69b682ece32f801fb1f4c378578"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-calico.linux-arm64.tar.zst",
+    "sha256": "1a2ed9f37befbc46e138113797c786994f8d71409bc193efdd7820b2df21f567"
   },
   "images-canal-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-canal.linux-amd64.tar.gz",
-    "sha256": "e86dfe169e85e9615dbaf339447aca12a009278414e9379bca5393bf4b367634"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-canal.linux-amd64.tar.gz",
+    "sha256": "6895377a55410745d82c07a8ed09a645953ed99aee223d68dfcb56704f5bed1f"
   },
   "images-canal-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-canal.linux-amd64.tar.zst",
-    "sha256": "18728448092a4578358910a818ad10f9eb3c1f2e45abd1cdc301633c2d011ee6"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-canal.linux-amd64.tar.zst",
+    "sha256": "5980d7011816529307a1b73dffd041128a632ca6d3586cab7657b850f59e8132"
   },
   "images-canal-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-canal.linux-arm64.tar.gz",
-    "sha256": "41cadc54e7ac243301d838ef94a692193b695e9096151487e9a2666787932514"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-canal.linux-arm64.tar.gz",
+    "sha256": "92eb598d32ff53cdd3ccbbc9529f4b62d81444837282c62b62460bfaae5e1376"
   },
   "images-canal-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-canal.linux-arm64.tar.zst",
-    "sha256": "deb2e4bce4613633897bf4fd41c0941bc73dfee195f04aad96d138a1d186c537"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-canal.linux-arm64.tar.zst",
+    "sha256": "9f92ea0bb544730ee878d06bd02030143ccedceaaf78452eb9f8efe6bcaa0914"
   },
   "images-cilium-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-cilium.linux-amd64.tar.gz",
-    "sha256": "2211540b3c4fdfb2707e87c1efd257377b0478bd1087e4e4fd1b7bcd6f8d548b"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-cilium.linux-amd64.tar.gz",
+    "sha256": "075a7c48ed7d9c8752c8d6e8ce7a2021fb61561456bbfee886149150c2a22d57"
   },
   "images-cilium-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-cilium.linux-amd64.tar.zst",
-    "sha256": "3f00203a7cda871f39332da93d0c0819d3e66af13de1b7a5cee9c3eda115376f"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-cilium.linux-amd64.tar.zst",
+    "sha256": "8717e81a771ff1ab5cf9fcbe729995681408c3798e10f45080460bdcbe86dc62"
   },
   "images-cilium-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-cilium.linux-arm64.tar.gz",
-    "sha256": "0ca20876d0c543bd3008ef0c3c90178945693a8708326125800d2c9498b39ca7"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-cilium.linux-arm64.tar.gz",
+    "sha256": "cef0ea00570c6bb4611c98780d941b7d0b99c96340bf9cb154d3a87240f97d15"
   },
   "images-cilium-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-cilium.linux-arm64.tar.zst",
-    "sha256": "8053bfddc3f6074b360f77e6b33d2ccf763d1da5237994acbd4b9ddfa81335ec"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-cilium.linux-arm64.tar.zst",
+    "sha256": "cdc422796bac082be4202792ca144da12bb360718ee080c9ad2296b7ab2b39d2"
   },
   "images-core-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-core.linux-amd64.tar.gz",
-    "sha256": "9a47a1ad7249cd4d23877de71a48687906ce64581ee36aa598e37c2d35861e27"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-core.linux-amd64.tar.gz",
+    "sha256": "e251c66331a742a896399ba47b1c48c5c9f76d6f725de05e4c3de43ba154cf92"
   },
   "images-core-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-core.linux-amd64.tar.zst",
-    "sha256": "d7034f420d00b017ce5d3d390369cd3a9732c80aa411f90fa3ea2d73580c36a7"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-core.linux-amd64.tar.zst",
+    "sha256": "7fb1d0ed3c57d5f1333e72fc6769a767fa7c3fb3f323b7c0b437ec5ad43aee45"
   },
   "images-core-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-core.linux-arm64.tar.gz",
-    "sha256": "01cb732535928dd0846cd7ef2c4f81f26f2c1648cb7b99f9af4b5e916f800358"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-core.linux-arm64.tar.gz",
+    "sha256": "6932cb70767fa295a3121d5fb0b58ae38ced2c022182875c50f5c7eb57375e67"
   },
   "images-core-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-core.linux-arm64.tar.zst",
-    "sha256": "ae51c7da470d33143ac56ae233fdd382022456ac3ff3501ac23a33aad306281e"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-core.linux-arm64.tar.zst",
+    "sha256": "73629b93ef7aefccbaf314c794ab53c8150e068925a07a0f902531ca3e4b4f63"
   },
   "images-flannel-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-flannel.linux-amd64.tar.gz",
-    "sha256": "f17ec1cad3eec69854cc74edfdb14f8d4b918901db307154df1b563eb47c8614"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-flannel.linux-amd64.tar.gz",
+    "sha256": "0be8f1d1a05036af86235ec6b33f87b1befac1f117f783c0140aa1d49e370b65"
   },
   "images-flannel-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-flannel.linux-amd64.tar.zst",
-    "sha256": "78e373b5ccadab4d3ee51716753e35c0e0fe19806a78e248cc9e060d4d2fc281"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-flannel.linux-amd64.tar.zst",
+    "sha256": "c8a4ef9f33d2f6093ed40bf5e84f166e467d4deb17ea0559bd6ed2e65dc25f71"
   },
   "images-flannel-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-flannel.linux-arm64.tar.gz",
-    "sha256": "b683be99fefde19d31f47ae683112d21c5a2c5e235d9017881f7c0eee995d4bf"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-flannel.linux-arm64.tar.gz",
+    "sha256": "e64d3bee2e253873a02d9b3377425462e23a6f75aed54a269984b9e020a1d9c5"
   },
   "images-flannel-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-flannel.linux-arm64.tar.zst",
-    "sha256": "dbf281828ed91b662489575bbc1f4516b2ad2038faa269690d563f80e1011796"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-flannel.linux-arm64.tar.zst",
+    "sha256": "975dbaf8f20695559e7708c9edc54b565e1f231f8c06acf9f1f9b5460df5aaa5"
   },
   "images-harvester-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-harvester.linux-amd64.tar.gz",
-    "sha256": "30cf69dd0e448378df01653e148a4682ba4c24badae48c43a4e45f43450a7d25"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-harvester.linux-amd64.tar.gz",
+    "sha256": "00ae7607ac94d296e7245e6e2c97798f59f18051e8c2b2f4bf02a189cff41dc5"
   },
   "images-harvester-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-harvester.linux-amd64.tar.zst",
-    "sha256": "214f773d0650861e0498471e90c35eb645e94602a1fee4622dafdbbe2f345678"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-harvester.linux-amd64.tar.zst",
+    "sha256": "85f5d99a1a0f63513831e8a5e1a95a06201b4b007ef87589fc3658ed6dd8e8e6"
   },
   "images-harvester-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-harvester.linux-arm64.tar.gz",
-    "sha256": "92ff0df225ef9fe79d545288f5126f0987586b78ab30dbea472b1c1dd56fba24"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-harvester.linux-arm64.tar.gz",
+    "sha256": "fd1761f7ed23970323aae49edaf29982da48d976c0f50ba48aaba5803ebeff69"
   },
   "images-harvester-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-harvester.linux-arm64.tar.zst",
-    "sha256": "78335db1fe3c4484961614d333844459c1754e6c99a3a000e1ee0cc3a3ca74b5"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-harvester.linux-arm64.tar.zst",
+    "sha256": "e01e287db28a4d1bf6392d1332ff16f5d8132dfecf42d25134320ab001ca4654"
   },
   "images-multus-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-multus.linux-amd64.tar.gz",
-    "sha256": "cab33b350910876ddf760acaac0c38fee6958bf5810bddb8b532d9302c68c1e9"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-multus.linux-amd64.tar.gz",
+    "sha256": "a33ff3c3c473a1e513cd45ca1b1e44a42affd4b7a2594cf2308cc85ef8d86a7f"
   },
   "images-multus-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-multus.linux-amd64.tar.zst",
-    "sha256": "f58f319b020fe305174d04bb97b8a700592ad7f49315d3c2d3213acf8d1605f5"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-multus.linux-amd64.tar.zst",
+    "sha256": "30ec99b7ab7400744506fb11caad4252e1457e20595a9bd89225a3fe7904d582"
   },
   "images-multus-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-multus.linux-arm64.tar.gz",
-    "sha256": "17f9cdd94e3ea2ce0d0b7b57f635835a890c8c26c0c577ac16c9da93ba61a906"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-multus.linux-arm64.tar.gz",
+    "sha256": "ce74b45832d999393fb4922b13b3508169691cecdb9f2f5d66cf2025a0e06892"
   },
   "images-multus-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-multus.linux-arm64.tar.zst",
-    "sha256": "1595213fda79aebd1de53604edc42f49041ac85a13e24df46018ca13bec87b01"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-multus.linux-arm64.tar.zst",
+    "sha256": "55a930813b5d6149b2208e4d769798908f1186f7ce71b763642e78e5aefa1c71"
   },
   "images-traefik-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-traefik.linux-amd64.tar.gz",
-    "sha256": "56749f315bda980e07b32822c8da2d02ae0130ae180326e8b9ff77eb135b0b3a"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-traefik.linux-amd64.tar.gz",
+    "sha256": "66e228cbc63a031ee8965f2875a2a8d9fa870255f925db10ac6a41261c4d959b"
   },
   "images-traefik-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-traefik.linux-amd64.tar.zst",
-    "sha256": "b0f3ecd052cc37a52bcd87ba22cd5bc3da3c1328800b3171d1f656c1b8da260e"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-traefik.linux-amd64.tar.zst",
+    "sha256": "8fda89620a7f025d5a50bbfadba403d632a91cea2bd82829d77b5a2ccea81419"
   },
   "images-traefik-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-traefik.linux-arm64.tar.gz",
-    "sha256": "5e8663e2406243f0b3be924c542ab41405a50af11c410b6eafcceeffb08bf725"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-traefik.linux-arm64.tar.gz",
+    "sha256": "525f358887b10257d32fc70dedb36193c04bed8f08e334f78de23cd7a5ed3c14"
   },
   "images-traefik-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-traefik.linux-arm64.tar.zst",
-    "sha256": "159504ec178c580959e7e3bb4035c7cc6095a6d40da73f9d2ab9b59be54b74e3"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-traefik.linux-arm64.tar.zst",
+    "sha256": "f2b3002a0c6d7cebebe47e15d7ae3d848bf6c23f6810883c6064bb59ad068d21"
   },
   "images-vsphere-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.gz",
-    "sha256": "6363acd7d92acf96824a7538593f06637bea43ff1e666e7171ccb64063e94f6f"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.gz",
+    "sha256": "6f80ba1bfa93b24163d930b1be7c6720c7e3eca16b2e84867205a954be09b99f"
   },
   "images-vsphere-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.35.10%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.zst",
-    "sha256": "efcc05738ddaa0debc5dda3b94dd13de61f00c33411dc70100fe76c132f0ad2b"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.35.12%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.zst",
+    "sha256": "58718494224a5368800a288cca65a47508277a5860d163f75ad8b7c249018ad0"
   }
 }
diff --git a/pkgs/applications/networking/cluster/rke2/1_35/versions.nix b/pkgs/applications/networking/cluster/rke2/1_35/versions.nix
index ac9f16e9ee39..6a7781518cfd 100644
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
+  rke2Version = "1.35.12+rke2r1";
+  rke2Commit = "bebfe41adaad39b0b0d1ceb3a7a8a7779a959d32";
+  rke2TarballHash = "sha256-H3SBHUnIIXKHXqYXXuYJeQDWuSVs5tRWoy/l8LQ9JR8=";
+  rke2VendorHash = "sha256-SSozXifHVWzwflpTGrWXEvsZOKcy1SOjqPykB9qlhOk=";
+  k8sImageTag = "v1.35.12-rke2r1-build20261209";
+  etcdVersion = "v3.6.17-k3s1-build20261210";
   pauseVersion = "3.10.2";
-  ccmVersion = "v1.35.10-0.20261016153020-10a456cdc331-build20261021";
-  dockerizedVersion = "v1.35.10-rke2r1";
-  helmJobVersion = "v0.13.3-build20261021";
+  ccmVersion = "v1.35-r3-build20261210";
+  dockerizedVersion = "v1.35.12-rke2r1";
+  helmJobVersion = "v0.14.2-build20261207";
   imagesVersions = with builtins; fromJSON (readFile ./images-versions.json);
 }
