From: "rorosen" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] rke2_1_37: 1.37.2+rke2r1 -> 1.37.3+rke2r1
Date: Sun, 13 Dec 2026 16:25:56 +0000
Message-ID: <601916.patch.8586a429f1e8@nixpkgs.nixlore.dev>
In-Reply-To: <601916@nixpkgs.nixlore.dev>
References: <601916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601916/commits/8586a429f1e80357597cd16a453a566d92d24d6e
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cluster/rke2/1_37/images-versions.json    | 134 +++++++++---------
 .../networking/cluster/rke2/1_37/versions.nix |  18 +--
 2 files changed, 76 insertions(+), 76 deletions(-)

diff --git a/pkgs/applications/networking/cluster/rke2/1_37/images-versions.json b/pkgs/applications/networking/cluster/rke2/1_37/images-versions.json
index cad09ff23fcf..157fb1d98693 100644
--- a/pkgs/applications/networking/cluster/rke2/1_37/images-versions.json
+++ b/pkgs/applications/networking/cluster/rke2/1_37/images-versions.json
@@ -1,138 +1,138 @@
 {
   "images-calico-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-calico.linux-amd64.tar.gz",
-    "sha256": "c2e8b931885d88479b2c764300beafec27989fb0c661f5a1a908b572b3f59442"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-calico.linux-amd64.tar.gz",
+    "sha256": "e75a894f8359459d12b88489de12219e70574c08b746a62b1efe9de3e2ad1666"
   },
   "images-calico-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-calico.linux-amd64.tar.zst",
-    "sha256": "37c63ca55bd65d3c8fde77e8f3618cd96dc9330318401749752d684fda385b88"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-calico.linux-amd64.tar.zst",
+    "sha256": "38205ac01aa9157463d1f77dbc0692a9a13195281cde8426d931c4a0e17c24db"
   },
   "images-calico-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-calico.linux-arm64.tar.gz",
-    "sha256": "e0214eb6213c8a30fd3b0a0ceaffe96145c21222cc728554cc28888de8bc6b09"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-calico.linux-arm64.tar.gz",
+    "sha256": "a485d0e58432cc7f41c66a6b675610d0702dd780f67d77da9f3db69f7316bd8a"
   },
   "images-calico-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-calico.linux-arm64.tar.zst",
-    "sha256": "65fa8075839580629c18679e1d805918cf13731c76533c0b7954ecbdcec9f9aa"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-calico.linux-arm64.tar.zst",
+    "sha256": "39dbbad0a155d27f3811e7614c8c2988b6297eb506ca1c169bd539d20b3265bc"
   },
   "images-canal-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-canal.linux-amd64.tar.gz",
-    "sha256": "da3de751cf87853cf0dc050f3466ffad4909e1abca0fe52629a868a464f716de"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-canal.linux-amd64.tar.gz",
+    "sha256": "d1d3e3d1585011381f84f297ae8168d4b2f6b91c05d078f36ee10321c388e284"
   },
   "images-canal-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-canal.linux-amd64.tar.zst",
-    "sha256": "18728448092a4578358910a818ad10f9eb3c1f2e45abd1cdc301633c2d011ee6"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-canal.linux-amd64.tar.zst",
+    "sha256": "bb5488c13ee3cda3ce5161a6da36ac6c4935293d0ed79c215700c73c6a149fc9"
   },
   "images-canal-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-canal.linux-arm64.tar.gz",
-    "sha256": "2679000bdf2f1a40be5b6647f200a2940d38d2895190edaba3ec2d16779f689e"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-canal.linux-arm64.tar.gz",
+    "sha256": "cac270080512cf3a5cbe9940e8339439a5a4b4fa60c5959363a973fc3d6ddcd0"
   },
   "images-canal-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-canal.linux-arm64.tar.zst",
-    "sha256": "deb2e4bce4613633897bf4fd41c0941bc73dfee195f04aad96d138a1d186c537"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-canal.linux-arm64.tar.zst",
+    "sha256": "322e131be055d81721a61b515fda44aa55804b4fbd24de0858119c9f05d7e730"
   },
   "images-cilium-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-cilium.linux-amd64.tar.gz",
-    "sha256": "34f663db1bc9f9bc45cfe78eecf7958fd283106edb6f4e0e6e81dd699c251995"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-cilium.linux-amd64.tar.gz",
+    "sha256": "b85fb01c6644180c9f3f4d6b54caddd8fb642917f9bcd75b3cc879c2cdac16b5"
   },
   "images-cilium-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-cilium.linux-amd64.tar.zst",
-    "sha256": "addccfc83d45e824f3d8a2c6b7fead32abb5eace239d9725c9c49fe1e15dd8e3"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-cilium.linux-amd64.tar.zst",
+    "sha256": "e8ec55441edb7eb08991d3aee62f09ec985c2e4f517fc04ed23f839d05933260"
   },
   "images-cilium-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-cilium.linux-arm64.tar.gz",
-    "sha256": "7c7a137988d07044fa4865fcc07d08463fbe2900314cf5f7b0b61b65142f1f4d"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-cilium.linux-arm64.tar.gz",
+    "sha256": "a61c778cb92851efd593beab8caa27ec8bb8a8edf87e58948575a70f57d15782"
   },
   "images-cilium-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-cilium.linux-arm64.tar.zst",
-    "sha256": "1bef41dafe75419c6c9528827407550e851b99e2d0b1fc27d1ff16bdd8089371"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-cilium.linux-arm64.tar.zst",
+    "sha256": "816761dba502be8fe358693e512d4a88890ec6a8e8c1d85f40c0b34c81405fef"
   },
   "images-core-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-core.linux-amd64.tar.gz",
-    "sha256": "5c4678c10f71c165f6658a421b982dcd5d030d4d7712b56b76a1583ce19ca6ed"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-core.linux-amd64.tar.gz",
+    "sha256": "8ea2d83ba69113afe5d84aaeca142f1674f2dfe2a130ae6cc4d30bec66d1ae2f"
   },
   "images-core-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-core.linux-amd64.tar.zst",
-    "sha256": "e517534d66ec29cd67eca8e16b4eb6f9838378e50a55569ecac2c420101aabd6"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-core.linux-amd64.tar.zst",
+    "sha256": "2b2341ceb775d03161408b5ffea86692f2415e25f7cfcf5d2181071edf8c357f"
   },
   "images-core-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-core.linux-arm64.tar.gz",
-    "sha256": "e8c579b17517be07d7573dcdda1ea3e0571de260341e2abc1c7d7fa19d010a9e"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-core.linux-arm64.tar.gz",
+    "sha256": "4b56d0c664d40337b66b8af5b662df8df91bcc750b970f6384eba084faf3f4ed"
   },
   "images-core-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-core.linux-arm64.tar.zst",
-    "sha256": "fd119f9a5ffffd64e7fa9384fc256e17979bf33da5a02a0b72b7438e322b62fe"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-core.linux-arm64.tar.zst",
+    "sha256": "e329677eb9ec51e15d2d959f44b6ce1d2f2a6fe89af0e95953383e513cd86218"
   },
   "images-flannel-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-flannel.linux-amd64.tar.gz",
-    "sha256": "759060542376c73cb67a070cc9493ec9c34d1d6f6ecd43458fee53fde4a7799a"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-flannel.linux-amd64.tar.gz",
+    "sha256": "c9f738629d0a1f9e58e5d57fbcb712ef8db5ec769585b3d0de44bf5b9de049ea"
   },
   "images-flannel-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-flannel.linux-amd64.tar.zst",
-    "sha256": "78e373b5ccadab4d3ee51716753e35c0e0fe19806a78e248cc9e060d4d2fc281"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-flannel.linux-amd64.tar.zst",
+    "sha256": "4ab50d20d40120ebc5633e9972f10b724e3ab5ede6d328c852be169c0c220c98"
   },
   "images-flannel-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-flannel.linux-arm64.tar.gz",
-    "sha256": "dbeb6281666148fb5caa4cca5564f968fd86bd7b28c63c81b7769263657cd67c"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-flannel.linux-arm64.tar.gz",
+    "sha256": "0164ae35121a2a8d6cca221c5ee3de8699c3777fd44bb3cbb73babac0bb372e0"
   },
   "images-flannel-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-flannel.linux-arm64.tar.zst",
-    "sha256": "dbf281828ed91b662489575bbc1f4516b2ad2038faa269690d563f80e1011796"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-flannel.linux-arm64.tar.zst",
+    "sha256": "5ac2f35194f8eb14c87ba77215442ab7a43564a10d53dff564ec0c9b31eb1557"
   },
   "images-harvester-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-harvester.linux-amd64.tar.gz",
-    "sha256": "f61d8e62c817745b460b050a3d2503f8d883ae6bf9022199a832d0fc2103fe14"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-harvester.linux-amd64.tar.gz",
+    "sha256": "acb2d28b22da9d27d8bd559778ddaeee108fd8b24d6414f4186ab407b3da3665"
   },
   "images-harvester-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-harvester.linux-amd64.tar.zst",
-    "sha256": "c4eb47658937fdabb3efbb63a5fe9ea2ca309d74ed2925773933469dc6c89e85"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-harvester.linux-amd64.tar.zst",
+    "sha256": "ea76e09cada3480913fa7eac47ae21d61cf7ab7fe4079697c3d5598bf2508b1c"
   },
   "images-harvester-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-harvester.linux-arm64.tar.gz",
-    "sha256": "2e3fd69571cd5fc4fa0e52ea2883c877d426d59a595bb45eef929453d2e62793"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-harvester.linux-arm64.tar.gz",
+    "sha256": "2dd9021d3e616d3d10705fc5ba5fb883f4ac971558327ec95d639d1afc568eae"
   },
   "images-harvester-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-harvester.linux-arm64.tar.zst",
-    "sha256": "352a38c214d87ccb34463dac9375993bb1dcc1049ec263efc1b8f591aad7766a"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-harvester.linux-arm64.tar.zst",
+    "sha256": "771966efd5ed973e788ef7c3cdcdb3b44784e8160671d7704ee7e71d39007458"
   },
   "images-ingress-nginx-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-ingress-nginx.linux-amd64.tar.gz",
-    "sha256": "e7addd43b4e5885987870f8dd4a03be96d7b61f95512cf9f9601ea5b7898f7f1"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-ingress-nginx.linux-amd64.tar.gz",
+    "sha256": "f3562f73dc8931460e61ecc9a3e706ddf0349d257b98496ec17e552baa639fe7"
   },
   "images-ingress-nginx-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-ingress-nginx.linux-amd64.tar.zst",
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-ingress-nginx.linux-amd64.tar.zst",
     "sha256": "81fa115487aeab7cfeb01ff20077dc01f6afc1f2a844c41c9efd05502f81bfd2"
   },
   "images-ingress-nginx-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-ingress-nginx.linux-arm64.tar.gz",
-    "sha256": "4fc307dcdca837aaf0c9cd40313e48633379e7e6b2b7d0fc64d7e090a11dd5ff"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-ingress-nginx.linux-arm64.tar.gz",
+    "sha256": "9b0d05c0fe3e1a1592ec1425671fc1e26d6734c938948a85a6ab149ddad031dd"
   },
   "images-ingress-nginx-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-ingress-nginx.linux-arm64.tar.zst",
-    "sha256": "ae55e099bc706ff46166843107097f61518d3c0a7832c3f71ba1171e4506d497"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-ingress-nginx.linux-arm64.tar.zst",
+    "sha256": "363f42d83118e3398e72996f6b42477230000ffd50d93fdda570140ea020539b"
   },
   "images-multus-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-multus.linux-amd64.tar.gz",
-    "sha256": "c87a4322a6fb5de81646141704cb9c4f8d41878484d86fd70cb62a9e9067463d"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-multus.linux-amd64.tar.gz",
+    "sha256": "8fdc251caae6650011a7a4774b7dcabdd465dc5714df6e6532f61c185aefc80e"
   },
   "images-multus-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-multus.linux-amd64.tar.zst",
-    "sha256": "ba3d35b9ba7806707674aaad60da8b093e272c2948325a62d88461145ba3645c"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-multus.linux-amd64.tar.zst",
+    "sha256": "1c223359f6b522fdf23d60ba6d54f2d7d127f3bc5575e9b57d22db49b9d47a3c"
   },
   "images-multus-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-multus.linux-arm64.tar.gz",
-    "sha256": "8daa1f503317fe1112381799a6eda9d395f2971e3fcbd6e6791f84f099372651"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-multus.linux-arm64.tar.gz",
+    "sha256": "40da5321961b17dd43bb149da1dd21be271b4bf46bf0d7d43bb656603ae8a5dc"
   },
   "images-multus-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-multus.linux-arm64.tar.zst",
-    "sha256": "27b787006bf9e2c6c4eac877eea3b66ce10aad91202e118ca9c1f78442823fd4"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-multus.linux-arm64.tar.zst",
+    "sha256": "d06c94a6754b6eda70ef542f668526170226c01362ce8036abc93ebc9b2ef2df"
   },
   "images-vsphere-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.gz",
-    "sha256": "99053389a7bc05dcd4b30e5c59352908fb09f10c6e58fae39f83c60aef4968d8"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.gz",
+    "sha256": "18c96acef463d4f8242d7c1e42dfa252412a3302c1a62d237619f4859ebd9db2"
   },
   "images-vsphere-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.zst",
-    "sha256": "b248b6c63c23ca58675f9f5700b6f34dfe013c21ecd903516300663d97dc19c4"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.zst",
+    "sha256": "dfd40d2d4607262c43a3bdeb3194792b19546457266e5d9ef554f25157b6c759"
   }
 }
diff --git a/pkgs/applications/networking/cluster/rke2/1_37/versions.nix b/pkgs/applications/networking/cluster/rke2/1_37/versions.nix
index 77a7c689c75c..0458267c9e37 100644
--- a/pkgs/applications/networking/cluster/rke2/1_37/versions.nix
+++ b/pkgs/applications/networking/cluster/rke2/1_37/versions.nix
@@ -1,13 +1,13 @@
 {
-  rke2Version = "1.37.2+rke2r1";
-  rke2Commit = "972ca61add47eabb7088d1304e523b4e8ee8b04b";
-  rke2TarballHash = "sha256-dcdawWYVDbv9FnW9eXRlVCUy4bdy5MWdwaWf7ZM7LBU=";
-  rke2VendorHash = "sha256-XIgj/FRW9zB04ma7dELvInhZ92jZt+4ByyKXyQ+iP5A=";
-  k8sImageTag = "v1.37.2-rke2r1-build20261029";
-  etcdVersion = "v3.7.1-k3s3-build20261020";
+  rke2Version = "1.37.3+rke2r1";
+  rke2Commit = "ae30c8d880495cf26dc844a9091dac7bed1bbf45";
+  rke2TarballHash = "sha256-h6W0Z3Pm/TV4eVsxmakQ3d2G7iNf5VARa3X2cmF3EVs=";
+  rke2VendorHash = "sha256-BBiuM/2K/1eibO0JsK6xPQCfItA9Xi/60tqUufNmE6s=";
+  k8sImageTag = "v1.37.3-rke2r1-build20261125";
+  etcdVersion = "v3.7.1-k3s3-build20261126";
   pauseVersion = "3.10.2";
-  ccmVersion = "v1.37.2-0.20261016152943-06368081f0b2-build20261021";
-  dockerizedVersion = "v1.37.2-rke2r1";
-  helmJobVersion = "v0.13.3-build20261021";
+  ccmVersion = "v1.37-r2-build20261130";
+  dockerizedVersion = "v1.37.3-rke2r1";
+  helmJobVersion = "v0.14.0-build20261117";
   imagesVersions = with builtins; fromJSON (readFile ./images-versions.json);
 }
