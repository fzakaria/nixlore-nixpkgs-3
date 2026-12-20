From: "rorosen" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rke2_1_37: 1.37.3+rke2r1 -> 1.37.4+rke2r1
Date: Sun, 20 Dec 2026 22:04:14 +0000
Message-ID: <605238.patch.0bd6502806ce@nixpkgs.nixlore.dev>
In-Reply-To: <605238@nixpkgs.nixlore.dev>
References: <605238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605238/commits/0bd6502806ce340bdd0cdf3d2a3c087cc43b04d5
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cluster/rke2/1_37/images-versions.json    | 132 +++++++++---------
 .../networking/cluster/rke2/1_37/versions.nix |  18 +--
 2 files changed, 75 insertions(+), 75 deletions(-)

diff --git a/pkgs/applications/networking/cluster/rke2/1_37/images-versions.json b/pkgs/applications/networking/cluster/rke2/1_37/images-versions.json
index 157fb1d98693..a3f4a6948cac 100644
--- a/pkgs/applications/networking/cluster/rke2/1_37/images-versions.json
+++ b/pkgs/applications/networking/cluster/rke2/1_37/images-versions.json
@@ -1,138 +1,138 @@
 {
   "images-calico-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-calico.linux-amd64.tar.gz",
-    "sha256": "e75a894f8359459d12b88489de12219e70574c08b746a62b1efe9de3e2ad1666"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-calico.linux-amd64.tar.gz",
+    "sha256": "b2a57fada41b307bdd5ab4275c72ce259be1b8b0cddfe124d7610b4a428c988e"
   },
   "images-calico-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-calico.linux-amd64.tar.zst",
-    "sha256": "38205ac01aa9157463d1f77dbc0692a9a13195281cde8426d931c4a0e17c24db"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-calico.linux-amd64.tar.zst",
+    "sha256": "73493ffcb28fd84a3a2f235c325e949fcf09d9dd4cde602a51ca3045ca4dafe0"
   },
   "images-calico-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-calico.linux-arm64.tar.gz",
-    "sha256": "a485d0e58432cc7f41c66a6b675610d0702dd780f67d77da9f3db69f7316bd8a"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-calico.linux-arm64.tar.gz",
+    "sha256": "f59e5d33b68a9fe710269bac8b88d76391f1f0774abfa30beba8d2f6c5036901"
   },
   "images-calico-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-calico.linux-arm64.tar.zst",
-    "sha256": "39dbbad0a155d27f3811e7614c8c2988b6297eb506ca1c169bd539d20b3265bc"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-calico.linux-arm64.tar.zst",
+    "sha256": "4ad83f64fc1e2081798e6dbdeacbe1a90a0b68ad762cb471c9db005b8e4138d2"
   },
   "images-canal-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-canal.linux-amd64.tar.gz",
-    "sha256": "d1d3e3d1585011381f84f297ae8168d4b2f6b91c05d078f36ee10321c388e284"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-canal.linux-amd64.tar.gz",
+    "sha256": "1b3b10eeb6cd4293cb90e453614a287460ae21a6176e35c1a3f90e342c87543e"
   },
   "images-canal-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-canal.linux-amd64.tar.zst",
-    "sha256": "bb5488c13ee3cda3ce5161a6da36ac6c4935293d0ed79c215700c73c6a149fc9"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-canal.linux-amd64.tar.zst",
+    "sha256": "afe9ffc7f9ecbaf48fbd4697a231fa406ba29e8ed241c97a685afe7d32a7cd77"
   },
   "images-canal-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-canal.linux-arm64.tar.gz",
-    "sha256": "cac270080512cf3a5cbe9940e8339439a5a4b4fa60c5959363a973fc3d6ddcd0"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-canal.linux-arm64.tar.gz",
+    "sha256": "040b55136abe96a693742b7663a7634cdb6a19a5352d5ce533c97295c65695ff"
   },
   "images-canal-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-canal.linux-arm64.tar.zst",
-    "sha256": "322e131be055d81721a61b515fda44aa55804b4fbd24de0858119c9f05d7e730"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-canal.linux-arm64.tar.zst",
+    "sha256": "a5f88f71553db7e9cafad3c559dff153a168fea2557ab1712329bbd2f2457587"
   },
   "images-cilium-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-cilium.linux-amd64.tar.gz",
-    "sha256": "b85fb01c6644180c9f3f4d6b54caddd8fb642917f9bcd75b3cc879c2cdac16b5"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-cilium.linux-amd64.tar.gz",
+    "sha256": "a51c484515776ea721bfc47952f92ed6107342e1a681c39c5ca3cfbf3ed6c394"
   },
   "images-cilium-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-cilium.linux-amd64.tar.zst",
-    "sha256": "e8ec55441edb7eb08991d3aee62f09ec985c2e4f517fc04ed23f839d05933260"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-cilium.linux-amd64.tar.zst",
+    "sha256": "f72c0c932996f27fa18c09820d9f05a056f1c1915d4aa528a672baab8c7afb72"
   },
   "images-cilium-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-cilium.linux-arm64.tar.gz",
-    "sha256": "a61c778cb92851efd593beab8caa27ec8bb8a8edf87e58948575a70f57d15782"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-cilium.linux-arm64.tar.gz",
+    "sha256": "c49e5ab4b1b9262b0510fd47423f9064b2fd94f0fc2c295c02bf95a02e40741e"
   },
   "images-cilium-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-cilium.linux-arm64.tar.zst",
-    "sha256": "816761dba502be8fe358693e512d4a88890ec6a8e8c1d85f40c0b34c81405fef"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-cilium.linux-arm64.tar.zst",
+    "sha256": "c503603dbd4bf64bc8f06f494ccb42fd4ba00d7f2ab82a39bc890d3ceb409388"
   },
   "images-core-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-core.linux-amd64.tar.gz",
-    "sha256": "8ea2d83ba69113afe5d84aaeca142f1674f2dfe2a130ae6cc4d30bec66d1ae2f"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-core.linux-amd64.tar.gz",
+    "sha256": "381fb1c0d20249c30e65b529f7c7f6357afbfe823e406a54743d61ca82168d55"
   },
   "images-core-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-core.linux-amd64.tar.zst",
-    "sha256": "2b2341ceb775d03161408b5ffea86692f2415e25f7cfcf5d2181071edf8c357f"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-core.linux-amd64.tar.zst",
+    "sha256": "20b21a92787bbaa32024aaf65554b3b2be5927839caf4591834670a382b096e7"
   },
   "images-core-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-core.linux-arm64.tar.gz",
-    "sha256": "4b56d0c664d40337b66b8af5b662df8df91bcc750b970f6384eba084faf3f4ed"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-core.linux-arm64.tar.gz",
+    "sha256": "611de9fc6dc72796e0998919bc0c146593a60662e69a1c4f87d7e2adb7838a14"
   },
   "images-core-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-core.linux-arm64.tar.zst",
-    "sha256": "e329677eb9ec51e15d2d959f44b6ce1d2f2a6fe89af0e95953383e513cd86218"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-core.linux-arm64.tar.zst",
+    "sha256": "bfd5854d83aa3285dcaaac6eb8dcbd42114b45bd6814c32a3174336d6adb8947"
   },
   "images-flannel-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-flannel.linux-amd64.tar.gz",
-    "sha256": "c9f738629d0a1f9e58e5d57fbcb712ef8db5ec769585b3d0de44bf5b9de049ea"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-flannel.linux-amd64.tar.gz",
+    "sha256": "2f203c43a3bba554f2ca2edb123c69b8368f85f18c92bc58b6e6f4401bca3b74"
   },
   "images-flannel-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-flannel.linux-amd64.tar.zst",
-    "sha256": "4ab50d20d40120ebc5633e9972f10b724e3ab5ede6d328c852be169c0c220c98"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-flannel.linux-amd64.tar.zst",
+    "sha256": "c8a4ef9f33d2f6093ed40bf5e84f166e467d4deb17ea0559bd6ed2e65dc25f71"
   },
   "images-flannel-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-flannel.linux-arm64.tar.gz",
-    "sha256": "0164ae35121a2a8d6cca221c5ee3de8699c3777fd44bb3cbb73babac0bb372e0"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-flannel.linux-arm64.tar.gz",
+    "sha256": "5d22f89802f519a4d292cc432e6a93785d4d20ade3d4a787eefd3900fab4f1c6"
   },
   "images-flannel-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-flannel.linux-arm64.tar.zst",
-    "sha256": "5ac2f35194f8eb14c87ba77215442ab7a43564a10d53dff564ec0c9b31eb1557"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-flannel.linux-arm64.tar.zst",
+    "sha256": "2edd5d762ae81e6efa2d559aca869756df997a5aba50153ecca7fbdefeb3255b"
   },
   "images-harvester-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-harvester.linux-amd64.tar.gz",
-    "sha256": "acb2d28b22da9d27d8bd559778ddaeee108fd8b24d6414f4186ab407b3da3665"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-harvester.linux-amd64.tar.gz",
+    "sha256": "10781f20f55dce90bca4bc49830609a7668edeeae82e1dc6292b4ca80d332ef9"
   },
   "images-harvester-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-harvester.linux-amd64.tar.zst",
-    "sha256": "ea76e09cada3480913fa7eac47ae21d61cf7ab7fe4079697c3d5598bf2508b1c"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-harvester.linux-amd64.tar.zst",
+    "sha256": "3e0cce32975ba99bacfb8d7efdced37fc5b0188f65ebb67e7e837f60bfdf1a42"
   },
   "images-harvester-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-harvester.linux-arm64.tar.gz",
-    "sha256": "2dd9021d3e616d3d10705fc5ba5fb883f4ac971558327ec95d639d1afc568eae"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-harvester.linux-arm64.tar.gz",
+    "sha256": "7c397eb91533c3be37366850376dc051f18ba9cfd4c5c227a2ac2183723c9189"
   },
   "images-harvester-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-harvester.linux-arm64.tar.zst",
-    "sha256": "771966efd5ed973e788ef7c3cdcdb3b44784e8160671d7704ee7e71d39007458"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-harvester.linux-arm64.tar.zst",
+    "sha256": "2fb9960dfc651ee516d84d4cd3ae768d9b9a1d60d24d9c4856a84fa5d0d8bf26"
   },
   "images-ingress-nginx-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-ingress-nginx.linux-amd64.tar.gz",
-    "sha256": "f3562f73dc8931460e61ecc9a3e706ddf0349d257b98496ec17e552baa639fe7"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-ingress-nginx.linux-amd64.tar.gz",
+    "sha256": "219d223ed3bfd539c82d0495d820f04f5e33d03be862db5a36dd3ce3c2797da7"
   },
   "images-ingress-nginx-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-ingress-nginx.linux-amd64.tar.zst",
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-ingress-nginx.linux-amd64.tar.zst",
     "sha256": "81fa115487aeab7cfeb01ff20077dc01f6afc1f2a844c41c9efd05502f81bfd2"
   },
   "images-ingress-nginx-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-ingress-nginx.linux-arm64.tar.gz",
-    "sha256": "9b0d05c0fe3e1a1592ec1425671fc1e26d6734c938948a85a6ab149ddad031dd"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-ingress-nginx.linux-arm64.tar.gz",
+    "sha256": "21719ffee080fc9288530cc4372a9eb1bee9ce582f5f974f3e8a007ed0458a25"
   },
   "images-ingress-nginx-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-ingress-nginx.linux-arm64.tar.zst",
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-ingress-nginx.linux-arm64.tar.zst",
     "sha256": "363f42d83118e3398e72996f6b42477230000ffd50d93fdda570140ea020539b"
   },
   "images-multus-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-multus.linux-amd64.tar.gz",
-    "sha256": "8fdc251caae6650011a7a4774b7dcabdd465dc5714df6e6532f61c185aefc80e"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-multus.linux-amd64.tar.gz",
+    "sha256": "7c1c703e40ebbe1685888b1abcf60e851403ee80ca3f8e6dc357f92513e96313"
   },
   "images-multus-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-multus.linux-amd64.tar.zst",
-    "sha256": "1c223359f6b522fdf23d60ba6d54f2d7d127f3bc5575e9b57d22db49b9d47a3c"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-multus.linux-amd64.tar.zst",
+    "sha256": "7c3581d934e5c30486bffc57a5b2911eb2bab3293e37b40a296e01d6b7323b9b"
   },
   "images-multus-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-multus.linux-arm64.tar.gz",
-    "sha256": "40da5321961b17dd43bb149da1dd21be271b4bf46bf0d7d43bb656603ae8a5dc"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-multus.linux-arm64.tar.gz",
+    "sha256": "c466303a292ca20980e83ea3e2cbf5fe4bbb232879819cbf876afa2561a66e3e"
   },
   "images-multus-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-multus.linux-arm64.tar.zst",
-    "sha256": "d06c94a6754b6eda70ef542f668526170226c01362ce8036abc93ebc9b2ef2df"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-multus.linux-arm64.tar.zst",
+    "sha256": "55a930813b5d6149b2208e4d769798908f1186f7ce71b763642e78e5aefa1c71"
   },
   "images-vsphere-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.gz",
-    "sha256": "18c96acef463d4f8242d7c1e42dfa252412a3302c1a62d237619f4859ebd9db2"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.gz",
+    "sha256": "4d152ce9b9ba842b56b4eba0457bb1aab15a9de7ff36af4c4c5b01d7b90b0384"
   },
   "images-vsphere-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.37.3%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.zst",
-    "sha256": "dfd40d2d4607262c43a3bdeb3194792b19546457266e5d9ef554f25157b6c759"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.37.4%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.zst",
+    "sha256": "ae51e1160272eddb7f54b54462e3d86f51c1245adc79638420f632dc19aa50e6"
   }
 }
diff --git a/pkgs/applications/networking/cluster/rke2/1_37/versions.nix b/pkgs/applications/networking/cluster/rke2/1_37/versions.nix
index 0458267c9e37..f8011a1b24cb 100644
--- a/pkgs/applications/networking/cluster/rke2/1_37/versions.nix
+++ b/pkgs/applications/networking/cluster/rke2/1_37/versions.nix
@@ -1,13 +1,13 @@
 {
-  rke2Version = "1.37.3+rke2r1";
-  rke2Commit = "ae30c8d880495cf26dc844a9091dac7bed1bbf45";
-  rke2TarballHash = "sha256-h6W0Z3Pm/TV4eVsxmakQ3d2G7iNf5VARa3X2cmF3EVs=";
-  rke2VendorHash = "sha256-BBiuM/2K/1eibO0JsK6xPQCfItA9Xi/60tqUufNmE6s=";
-  k8sImageTag = "v1.37.3-rke2r1-build20261125";
-  etcdVersion = "v3.7.1-k3s3-build20261126";
+  rke2Version = "1.37.4+rke2r1";
+  rke2Commit = "d541d07b1bde3a3191a4d1241263deb397765c4c";
+  rke2TarballHash = "sha256-2oJVIgxuqjb8iWQeDIHiwdrwAjL5U4oTKJ9dz/wYgqA=";
+  rke2VendorHash = "sha256-HUioYK9DzvvvxImajesaigFo8iebDNyzRLtNZZWC52E=";
+  k8sImageTag = "v1.37.4-rke2r1-build20261209";
+  etcdVersion = "v3.7.4-k3s1-build20261210";
   pauseVersion = "3.10.2";
-  ccmVersion = "v1.37-r2-build20261130";
-  dockerizedVersion = "v1.37.3-rke2r1";
-  helmJobVersion = "v0.14.0-build20261117";
+  ccmVersion = "v1.37-r3-build20261210";
+  dockerizedVersion = "v1.37.4-rke2r1";
+  helmJobVersion = "v0.14.2-build20261207";
   imagesVersions = with builtins; fromJSON (readFile ./images-versions.json);
 }
