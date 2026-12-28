From: "rorosen" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] rke2_1_37: 1.37.2+rke2r1 -> 1.37.4+rke2r1
Date: Mon, 28 Dec 2026 17:10:15 +0000
Message-ID: <608586.patch.652cd5e94925@nixpkgs.nixlore.dev>
In-Reply-To: <608586@nixpkgs.nixlore.dev>
References: <608586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608586/commits/652cd5e94925003a10c98e1068663dad09767ea1
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228171015.-8_rM7GKm_GRJawRYHAoDapCQhuZP6SRj9Jte-Xrrdw@z>

https://github.com/rancher/rke2/releases/tag/v1.37.4%2Brke2r1

Not-cherry-picked-because: 1.37.3+rke2r1 skipped on release-26.11
---
 .../cluster/rke2/1_37/images-versions.json    | 134 +++++++++---------
 .../networking/cluster/rke2/1_37/versions.nix |  18 +--
 2 files changed, 76 insertions(+), 76 deletions(-)

diff --git a/pkgs/applications/networking/cluster/rke2/1_37/images-versions.json b/pkgs/applications/networking/cluster/rke2/1_37/images-versions.json
index cad09ff23fcf..a3f4a6948cac 100644
--- a/pkgs/applications/networking/cluster/rke2/1_37/images-versions.json
+++ b/pkgs/applications/networking/cluster/rke2/1_37/images-versions.json
@@ -1,138 +1,138 @@
 {
   "images-calico-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-calico.linux-amd64.tar.gz",
-    "sha256": "c2e8b931885d88479b2c764300beafec27989fb0c661f5a1a908b572b3f59442"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-calico.linux-amd64.tar.gz",
+    "sha256": "b2a57fada41b307bdd5ab4275c72ce259be1b8b0cddfe124d7610b4a428c988e"
   },
   "images-calico-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-calico.linux-amd64.tar.zst",
-    "sha256": "37c63ca55bd65d3c8fde77e8f3618cd96dc9330318401749752d684fda385b88"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-calico.linux-amd64.tar.zst",
+    "sha256": "73493ffcb28fd84a3a2f235c325e949fcf09d9dd4cde602a51ca3045ca4dafe0"
   },
   "images-calico-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-calico.linux-arm64.tar.gz",
-    "sha256": "e0214eb6213c8a30fd3b0a0ceaffe96145c21222cc728554cc28888de8bc6b09"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-calico.linux-arm64.tar.gz",
+    "sha256": "f59e5d33b68a9fe710269bac8b88d76391f1f0774abfa30beba8d2f6c5036901"
   },
   "images-calico-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-calico.linux-arm64.tar.zst",
-    "sha256": "65fa8075839580629c18679e1d805918cf13731c76533c0b7954ecbdcec9f9aa"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-calico.linux-arm64.tar.zst",
+    "sha256": "4ad83f64fc1e2081798e6dbdeacbe1a90a0b68ad762cb471c9db005b8e4138d2"
   },
   "images-canal-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-canal.linux-amd64.tar.gz",
-    "sha256": "da3de751cf87853cf0dc050f3466ffad4909e1abca0fe52629a868a464f716de"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-canal.linux-amd64.tar.gz",
+    "sha256": "1b3b10eeb6cd4293cb90e453614a287460ae21a6176e35c1a3f90e342c87543e"
   },
   "images-canal-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-canal.linux-amd64.tar.zst",
-    "sha256": "18728448092a4578358910a818ad10f9eb3c1f2e45abd1cdc301633c2d011ee6"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-canal.linux-amd64.tar.zst",
+    "sha256": "afe9ffc7f9ecbaf48fbd4697a231fa406ba29e8ed241c97a685afe7d32a7cd77"
   },
   "images-canal-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-canal.linux-arm64.tar.gz",
-    "sha256": "2679000bdf2f1a40be5b6647f200a2940d38d2895190edaba3ec2d16779f689e"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-canal.linux-arm64.tar.gz",
+    "sha256": "040b55136abe96a693742b7663a7634cdb6a19a5352d5ce533c97295c65695ff"
   },
   "images-canal-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-canal.linux-arm64.tar.zst",
-    "sha256": "deb2e4bce4613633897bf4fd41c0941bc73dfee195f04aad96d138a1d186c537"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-canal.linux-arm64.tar.zst",
+    "sha256": "a5f88f71553db7e9cafad3c559dff153a168fea2557ab1712329bbd2f2457587"
   },
   "images-cilium-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-cilium.linux-amd64.tar.gz",
-    "sha256": "34f663db1bc9f9bc45cfe78eecf7958fd283106edb6f4e0e6e81dd699c251995"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-cilium.linux-amd64.tar.gz",
+    "sha256": "a51c484515776ea721bfc47952f92ed6107342e1a681c39c5ca3cfbf3ed6c394"
   },
   "images-cilium-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-cilium.linux-amd64.tar.zst",
-    "sha256": "addccfc83d45e824f3d8a2c6b7fead32abb5eace239d9725c9c49fe1e15dd8e3"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-cilium.linux-amd64.tar.zst",
+    "sha256": "f72c0c932996f27fa18c09820d9f05a056f1c1915d4aa528a672baab8c7afb72"
   },
   "images-cilium-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-cilium.linux-arm64.tar.gz",
-    "sha256": "7c7a137988d07044fa4865fcc07d08463fbe2900314cf5f7b0b61b65142f1f4d"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-cilium.linux-arm64.tar.gz",
+    "sha256": "c49e5ab4b1b9262b0510fd47423f9064b2fd94f0fc2c295c02bf95a02e40741e"
   },
   "images-cilium-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-cilium.linux-arm64.tar.zst",
-    "sha256": "1bef41dafe75419c6c9528827407550e851b99e2d0b1fc27d1ff16bdd8089371"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-cilium.linux-arm64.tar.zst",
+    "sha256": "c503603dbd4bf64bc8f06f494ccb42fd4ba00d7f2ab82a39bc890d3ceb409388"
   },
   "images-core-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-core.linux-amd64.tar.gz",
-    "sha256": "5c4678c10f71c165f6658a421b982dcd5d030d4d7712b56b76a1583ce19ca6ed"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-core.linux-amd64.tar.gz",
+    "sha256": "381fb1c0d20249c30e65b529f7c7f6357afbfe823e406a54743d61ca82168d55"
   },
   "images-core-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-core.linux-amd64.tar.zst",
-    "sha256": "e517534d66ec29cd67eca8e16b4eb6f9838378e50a55569ecac2c420101aabd6"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-core.linux-amd64.tar.zst",
+    "sha256": "20b21a92787bbaa32024aaf65554b3b2be5927839caf4591834670a382b096e7"
   },
   "images-core-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-core.linux-arm64.tar.gz",
-    "sha256": "e8c579b17517be07d7573dcdda1ea3e0571de260341e2abc1c7d7fa19d010a9e"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-core.linux-arm64.tar.gz",
+    "sha256": "611de9fc6dc72796e0998919bc0c146593a60662e69a1c4f87d7e2adb7838a14"
   },
   "images-core-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-core.linux-arm64.tar.zst",
-    "sha256": "fd119f9a5ffffd64e7fa9384fc256e17979bf33da5a02a0b72b7438e322b62fe"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-core.linux-arm64.tar.zst",
+    "sha256": "bfd5854d83aa3285dcaaac6eb8dcbd42114b45bd6814c32a3174336d6adb8947"
   },
   "images-flannel-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-flannel.linux-amd64.tar.gz",
-    "sha256": "759060542376c73cb67a070cc9493ec9c34d1d6f6ecd43458fee53fde4a7799a"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-flannel.linux-amd64.tar.gz",
+    "sha256": "2f203c43a3bba554f2ca2edb123c69b8368f85f18c92bc58b6e6f4401bca3b74"
   },
   "images-flannel-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-flannel.linux-amd64.tar.zst",
-    "sha256": "78e373b5ccadab4d3ee51716753e35c0e0fe19806a78e248cc9e060d4d2fc281"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-flannel.linux-amd64.tar.zst",
+    "sha256": "c8a4ef9f33d2f6093ed40bf5e84f166e467d4deb17ea0559bd6ed2e65dc25f71"
   },
   "images-flannel-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-flannel.linux-arm64.tar.gz",
-    "sha256": "dbeb6281666148fb5caa4cca5564f968fd86bd7b28c63c81b7769263657cd67c"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-flannel.linux-arm64.tar.gz",
+    "sha256": "5d22f89802f519a4d292cc432e6a93785d4d20ade3d4a787eefd3900fab4f1c6"
   },
   "images-flannel-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-flannel.linux-arm64.tar.zst",
-    "sha256": "dbf281828ed91b662489575bbc1f4516b2ad2038faa269690d563f80e1011796"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-flannel.linux-arm64.tar.zst",
+    "sha256": "2edd5d762ae81e6efa2d559aca869756df997a5aba50153ecca7fbdefeb3255b"
   },
   "images-harvester-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-harvester.linux-amd64.tar.gz",
-    "sha256": "f61d8e62c817745b460b050a3d2503f8d883ae6bf9022199a832d0fc2103fe14"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-harvester.linux-amd64.tar.gz",
+    "sha256": "10781f20f55dce90bca4bc49830609a7668edeeae82e1dc6292b4ca80d332ef9"
   },
   "images-harvester-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-harvester.linux-amd64.tar.zst",
-    "sha256": "c4eb47658937fdabb3efbb63a5fe9ea2ca309d74ed2925773933469dc6c89e85"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-harvester.linux-amd64.tar.zst",
+    "sha256": "3e0cce32975ba99bacfb8d7efdced37fc5b0188f65ebb67e7e837f60bfdf1a42"
   },
   "images-harvester-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-harvester.linux-arm64.tar.gz",
-    "sha256": "2e3fd69571cd5fc4fa0e52ea2883c877d426d59a595bb45eef929453d2e62793"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-harvester.linux-arm64.tar.gz",
+    "sha256": "7c397eb91533c3be37366850376dc051f18ba9cfd4c5c227a2ac2183723c9189"
   },
   "images-harvester-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-harvester.linux-arm64.tar.zst",
-    "sha256": "352a38c214d87ccb34463dac9375993bb1dcc1049ec263efc1b8f591aad7766a"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-harvester.linux-arm64.tar.zst",
+    "sha256": "2fb9960dfc651ee516d84d4cd3ae768d9b9a1d60d24d9c4856a84fa5d0d8bf26"
   },
   "images-ingress-nginx-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-ingress-nginx.linux-amd64.tar.gz",
-    "sha256": "e7addd43b4e5885987870f8dd4a03be96d7b61f95512cf9f9601ea5b7898f7f1"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-ingress-nginx.linux-amd64.tar.gz",
+    "sha256": "219d223ed3bfd539c82d0495d820f04f5e33d03be862db5a36dd3ce3c2797da7"
   },
   "images-ingress-nginx-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-ingress-nginx.linux-amd64.tar.zst",
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-ingress-nginx.linux-amd64.tar.zst",
     "sha256": "81fa115487aeab7cfeb01ff20077dc01f6afc1f2a844c41c9efd05502f81bfd2"
   },
   "images-ingress-nginx-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-ingress-nginx.linux-arm64.tar.gz",
-    "sha256": "4fc307dcdca837aaf0c9cd40313e48633379e7e6b2b7d0fc64d7e090a11dd5ff"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-ingress-nginx.linux-arm64.tar.gz",
+    "sha256": "21719ffee080fc9288530cc4372a9eb1bee9ce582f5f974f3e8a007ed0458a25"
   },
   "images-ingress-nginx-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-ingress-nginx.linux-arm64.tar.zst",
-    "sha256": "ae55e099bc706ff46166843107097f61518d3c0a7832c3f71ba1171e4506d497"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-ingress-nginx.linux-arm64.tar.zst",
+    "sha256": "363f42d83118e3398e72996f6b42477230000ffd50d93fdda570140ea020539b"
   },
   "images-multus-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-multus.linux-amd64.tar.gz",
-    "sha256": "c87a4322a6fb5de81646141704cb9c4f8d41878484d86fd70cb62a9e9067463d"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-multus.linux-amd64.tar.gz",
+    "sha256": "7c1c703e40ebbe1685888b1abcf60e851403ee80ca3f8e6dc357f92513e96313"
   },
   "images-multus-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-multus.linux-amd64.tar.zst",
-    "sha256": "ba3d35b9ba7806707674aaad60da8b093e272c2948325a62d88461145ba3645c"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-multus.linux-amd64.tar.zst",
+    "sha256": "7c3581d934e5c30486bffc57a5b2911eb2bab3293e37b40a296e01d6b7323b9b"
   },
   "images-multus-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-multus.linux-arm64.tar.gz",
-    "sha256": "8daa1f503317fe1112381799a6eda9d395f2971e3fcbd6e6791f84f099372651"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-multus.linux-arm64.tar.gz",
+    "sha256": "c466303a292ca20980e83ea3e2cbf5fe4bbb232879819cbf876afa2561a66e3e"
   },
   "images-multus-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-multus.linux-arm64.tar.zst",
-    "sha256": "27b787006bf9e2c6c4eac877eea3b66ce10aad91202e118ca9c1f78442823fd4"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-multus.linux-arm64.tar.zst",
+    "sha256": "55a930813b5d6149b2208e4d769798908f1186f7ce71b763642e78e5aefa1c71"
   },
   "images-vsphere-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.gz",
-    "sha256": "99053389a7bc05dcd4b30e5c59352908fb09f10c6e58fae39f83c60aef4968d8"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.gz",
+    "sha256": "4d152ce9b9ba842b56b4eba0457bb1aab15a9de7ff36af4c4c5b01d7b90b0384"
   },
   "images-vsphere-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.2%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.zst",
-    "sha256": "b248b6c63c23ca58675f9f5700b6f34dfe013c21ecd903516300663d97dc19c4"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.zst",
+    "sha256": "ae51e1160272eddb7f54b54462e3d86f51c1245adc79638420f632dc19aa50e6"
   }
 }
diff --git a/pkgs/applications/networking/cluster/rke2/1_37/versions.nix b/pkgs/applications/networking/cluster/rke2/1_37/versions.nix
index 77a7c689c75c..f8011a1b24cb 100644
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
+  rke2Version = "1.37.4+rke2r1";
+  rke2Commit = "d541d07b1bde3a3191a4d1241263deb397765c4c";
+  rke2TarballHash = "sha256-2oJVIgxuqjb8iWQeDIHiwdrwAjL5U4oTKJ9dz/wYgqA=";
+  rke2VendorHash = "sha256-HUioYK9DzvvvxImajesaigFo8iebDNyzRLtNZZWC52E=";
+  k8sImageTag = "v1.37.4-rke2r1-build20261209";
+  etcdVersion = "v3.7.4-k3s1-build20261210";
   pauseVersion = "3.10.2";
-  ccmVersion = "v1.37.2-0.20261016152943-06368081f0b2-build20261021";
-  dockerizedVersion = "v1.37.2-rke2r1";
-  helmJobVersion = "v0.13.3-build20261021";
+  ccmVersion = "v1.37-r3-build20261210";
+  dockerizedVersion = "v1.37.4-rke2r1";
+  helmJobVersion = "v0.14.2-build20261207";
   imagesVersions = with builtins; fromJSON (readFile ./images-versions.json);
 }
