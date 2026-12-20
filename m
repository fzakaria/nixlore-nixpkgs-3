From: "rorosen" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rke2_1_36: 1.36.7+rke2r1 -> 1.36.8+rke2r1
Date: Sun, 20 Dec 2026 22:04:13 +0000
Message-ID: <605238.patch.943f9492b322@nixpkgs.nixlore.dev>
In-Reply-To: <605238@nixpkgs.nixlore.dev>
References: <605238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605238/commits/943f9492b322781809ea4cc20284e9746871d66d
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rancher/rke2/releases/tag/v1.36.8%2Brke2r1
---
 .../cluster/rke2/1_36/images-versions.json    | 132 +++++++++---------
 .../networking/cluster/rke2/1_36/versions.nix |  18 +--
 2 files changed, 75 insertions(+), 75 deletions(-)

diff --git a/pkgs/applications/networking/cluster/rke2/1_36/images-versions.json b/pkgs/applications/networking/cluster/rke2/1_36/images-versions.json
index 3872d75be268..733c3948c5fd 100644
--- a/pkgs/applications/networking/cluster/rke2/1_36/images-versions.json
+++ b/pkgs/applications/networking/cluster/rke2/1_36/images-versions.json
@@ -1,138 +1,138 @@
 {
   "images-calico-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-calico.linux-amd64.tar.gz",
-    "sha256": "5c729024163fe3ecabdce7ff31026118469439694ab5b90dd2c66bdb9c5f3653"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-calico.linux-amd64.tar.gz",
+    "sha256": "bc11cb68f48c15cc2e1b07a32cbdddcaccadcc93e4555a635ece57c21063bcec"
   },
   "images-calico-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-calico.linux-amd64.tar.zst",
-    "sha256": "5d43639c6b8fcd1d48939572505845d391b02fdf5569a11bdf86d2e1404e3b99"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-calico.linux-amd64.tar.zst",
+    "sha256": "6889a5428f6b4a14cbb78156dc730e270180d9e6dc8ed557f646b82a407dfff4"
   },
   "images-calico-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-calico.linux-arm64.tar.gz",
-    "sha256": "244ce378e349c8d9ae5575ca33d4dbf5e68d1c8de91c9d3bfd0426802dffacbe"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-calico.linux-arm64.tar.gz",
+    "sha256": "6671c89a3999bd0d8f26c8b20967d56720ca960d222ed60809a690fa12b60ac9"
   },
   "images-calico-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-calico.linux-arm64.tar.zst",
-    "sha256": "0cd6061c468b6dca37bbdb5897fba52b1ed46a8981ea2bd90423e623b64d88c8"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-calico.linux-arm64.tar.zst",
+    "sha256": "b4083e2845ccc9f2fedc848be43a64ea69faf338e703eb5bda666b9bd874d141"
   },
   "images-canal-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-canal.linux-amd64.tar.gz",
-    "sha256": "041f17a14c7debf794044713d3a62c0425b2bbac4a8014aaa691a4b63a63edb0"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-canal.linux-amd64.tar.gz",
+    "sha256": "ad7f3b775ed204b16530876c0db9aafe0cd71d40d85a091f7b93c5fe64e409b4"
   },
   "images-canal-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-canal.linux-amd64.tar.zst",
-    "sha256": "bb5488c13ee3cda3ce5161a6da36ac6c4935293d0ed79c215700c73c6a149fc9"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-canal.linux-amd64.tar.zst",
+    "sha256": "efe0790503090387ac95b0ada60b4283b7ead37b66a1c34e804d1f650fa5daa5"
   },
   "images-canal-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-canal.linux-arm64.tar.gz",
-    "sha256": "4ff358a7cd07dbf419c57694ec0f9425728e44ece817d42e503dfb4f205a9b9a"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-canal.linux-arm64.tar.gz",
+    "sha256": "4e0ed7b2fc1890923001e702fa7d8fea3b2714dcc1cca983ff3b7ecdd2d8b762"
   },
   "images-canal-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-canal.linux-arm64.tar.zst",
-    "sha256": "e834e3999132a02c7334826da66f82fb026bdced7c74b831a92d635bfd41b359"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-canal.linux-arm64.tar.zst",
+    "sha256": "9f92ea0bb544730ee878d06bd02030143ccedceaaf78452eb9f8efe6bcaa0914"
   },
   "images-cilium-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-cilium.linux-amd64.tar.gz",
-    "sha256": "9e24ecf33ca40363946ddb259b49f652722af6012096c34d0021c2a6ed0b2c5e"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-cilium.linux-amd64.tar.gz",
+    "sha256": "490ef3f1d3a6a7eca14c62f88730437db3099811ba1b2cca63d5581c6a817671"
   },
   "images-cilium-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-cilium.linux-amd64.tar.zst",
-    "sha256": "a5f68758508bcb55468e7043ec0acbeeecc3f35fd6b964c0433304adea7c8dec"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-cilium.linux-amd64.tar.zst",
+    "sha256": "0188e27f42d9b4dfc9c6a9d743956c828f70a325580b7a7c47220019e369ef93"
   },
   "images-cilium-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-cilium.linux-arm64.tar.gz",
-    "sha256": "b8660418d33bb8e56f94db276fc25bb280fbf06da412a012f3629442133123e2"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-cilium.linux-arm64.tar.gz",
+    "sha256": "a08e53f8df8fcef878cfa2e00206f2777937ede539d5af9d1ad400d56e56b1ba"
   },
   "images-cilium-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-cilium.linux-arm64.tar.zst",
-    "sha256": "a82a1a3f74e720104a501c4615d2856ab2a4b0ebec1ff9ad17ebe61127185fd9"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-cilium.linux-arm64.tar.zst",
+    "sha256": "a29c8af21d9aaf7e938bca806661fa228f991b735207c4201f6649304c0ff855"
   },
   "images-core-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-core.linux-amd64.tar.gz",
-    "sha256": "8675c82ca25830c08767cf8577e0d2eded389b9b7e1d4f74654165d4ece5178f"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-core.linux-amd64.tar.gz",
+    "sha256": "62823b67f32a5e2919bcec112181eaa9afb4e69aa233cc9e74fb9458b7e4c9d5"
   },
   "images-core-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-core.linux-amd64.tar.zst",
-    "sha256": "9994d813910492ae3f243c115673b30f0b146acc3e8ea3620978c18366951ae0"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-core.linux-amd64.tar.zst",
+    "sha256": "1d9a56a96c92a9683417236c436b06014f25924b39af39b93c7f314f9c01ddac"
   },
   "images-core-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-core.linux-arm64.tar.gz",
-    "sha256": "20fad76223e2f86fcd39235c3fa51296e70c23204e63e95b38f013e3ae688c36"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-core.linux-arm64.tar.gz",
+    "sha256": "a27d84788730bb3741024dddaa5ce908e7b640c85903f2e466a9dd44e0728ee3"
   },
   "images-core-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-core.linux-arm64.tar.zst",
-    "sha256": "e5d4cb5a0041f882d038bdd3c17d7660dbfecdfe881465270dd71ebd92317da1"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-core.linux-arm64.tar.zst",
+    "sha256": "0db97112099eaf75ba6125c770ab52d1afb390684e9e234ed543b01026798f8f"
   },
   "images-flannel-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-flannel.linux-amd64.tar.gz",
-    "sha256": "eac53e2422b392adafd92eb97b2c2d5c0bd43acd75d914e9c90bff8765bbe838"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-flannel.linux-amd64.tar.gz",
+    "sha256": "4f10835cfc5035e4a6a751eb87d8333aa86a388488b00ea4aab1ba2b4e8d7139"
   },
   "images-flannel-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-flannel.linux-amd64.tar.zst",
-    "sha256": "4ab50d20d40120ebc5633e9972f10b724e3ab5ede6d328c852be169c0c220c98"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-flannel.linux-amd64.tar.zst",
+    "sha256": "c8a4ef9f33d2f6093ed40bf5e84f166e467d4deb17ea0559bd6ed2e65dc25f71"
   },
   "images-flannel-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-flannel.linux-arm64.tar.gz",
-    "sha256": "a199a91a41232087934d9714cee8000e6250073d55940040f2eef17daff2ea7e"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-flannel.linux-arm64.tar.gz",
+    "sha256": "1a5305407f373c90ce80ce3c316f23bba435b440e9cdde1e62c6abf71662bfd2"
   },
   "images-flannel-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-flannel.linux-arm64.tar.zst",
-    "sha256": "aba6bc99b1db4bd1084e9665d8da33fa12b041da6624a893078391ee1a39210f"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-flannel.linux-arm64.tar.zst",
+    "sha256": "2edd5d762ae81e6efa2d559aca869756df997a5aba50153ecca7fbdefeb3255b"
   },
   "images-harvester-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-harvester.linux-amd64.tar.gz",
-    "sha256": "2ac42f573c7a9932a1433621f54ffa402cb032358df5998eccbff5bc090d3955"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-harvester.linux-amd64.tar.gz",
+    "sha256": "4bed53b68f88b7a34e4285fceb73f2116bd36f270152dd10423ea2c5901ae1ad"
   },
   "images-harvester-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-harvester.linux-amd64.tar.zst",
-    "sha256": "05c6681a06889d88c338b836d84767fa8f7499dd328c786eb53c6c6b1784e470"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-harvester.linux-amd64.tar.zst",
+    "sha256": "27a8a2649bd8972711f02ce9886f03f231496b3b49cd162ca3db6fe324cfa439"
   },
   "images-harvester-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-harvester.linux-arm64.tar.gz",
-    "sha256": "62f1146c231bd8d2ae5701cc1c0543a3923fe2e259eb32e568ccec5138396487"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-harvester.linux-arm64.tar.gz",
+    "sha256": "cc7105079de340f649861f9899e2d20dd6dcabdee29b80161accd4e8b74b2066"
   },
   "images-harvester-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-harvester.linux-arm64.tar.zst",
-    "sha256": "e87ab4cb14202d2e16b744c1117bec19184b9729727a4e0d61286fb89ae5ca36"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-harvester.linux-arm64.tar.zst",
+    "sha256": "fd6a905688953af9d96c2c2f02b6ffd01ec73f09fe9f7569f9a89ec5a4ba951e"
   },
   "images-ingress-nginx-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-ingress-nginx.linux-amd64.tar.gz",
-    "sha256": "56059d104c990f0db5bdb0505bd661ca5e68ccad9b9398ff4cd26d090e056421"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-ingress-nginx.linux-amd64.tar.gz",
+    "sha256": "22ac87dcc7b8a11993b090668bf80400f951e0cad02a9e268b87d9ed21dd080c"
   },
   "images-ingress-nginx-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-ingress-nginx.linux-amd64.tar.zst",
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-ingress-nginx.linux-amd64.tar.zst",
     "sha256": "eee62db74fa50360b3badccd9f2aba1c373b6c2af63665cba359858d517a90dd"
   },
   "images-ingress-nginx-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-ingress-nginx.linux-arm64.tar.gz",
-    "sha256": "cfda40ea3b4c31e33f06207e2b6f9cb3da21788d39ffc8fa77674252a899982a"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-ingress-nginx.linux-arm64.tar.gz",
+    "sha256": "dfa82e9130fd8f62d15ca6b64e740d8e4a8cb72376fb926cd7b028bb4e5ea790"
   },
   "images-ingress-nginx-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-ingress-nginx.linux-arm64.tar.zst",
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-ingress-nginx.linux-arm64.tar.zst",
     "sha256": "ae55e099bc706ff46166843107097f61518d3c0a7832c3f71ba1171e4506d497"
   },
   "images-multus-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-multus.linux-amd64.tar.gz",
-    "sha256": "b245ae785e1687ab3cdc6c661a0faa23aac1da37c0fd6131b13fdab3c8717ea4"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-multus.linux-amd64.tar.gz",
+    "sha256": "fd13c7051b1e21b5b8efebdf9431e5db91d62c0843d77245c332ece0c711df9e"
   },
   "images-multus-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-multus.linux-amd64.tar.zst",
-    "sha256": "bab0d22ac011bcad1a65ab787442e46275b9e156f147e43b5f2a82ab261175d0"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-multus.linux-amd64.tar.zst",
+    "sha256": "e9185a0b77a6cbfcd19540dd62f85e4bce9383d55285f93ff2684874c4bc862d"
   },
   "images-multus-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-multus.linux-arm64.tar.gz",
-    "sha256": "0288b7655baed1f4a63522e87a4b70339a758893585bdae57e12eefdd1433918"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-multus.linux-arm64.tar.gz",
+    "sha256": "6fee87a9f308c777723a28540a1d0ae4b554940d1889d155d167c5c715a550f6"
   },
   "images-multus-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-multus.linux-arm64.tar.zst",
-    "sha256": "d06c94a6754b6eda70ef542f668526170226c01362ce8036abc93ebc9b2ef2df"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-multus.linux-arm64.tar.zst",
+    "sha256": "40b457248cfb42153b50c58a0fe802d6b6ae7d6c278068483a99a48562f86549"
   },
   "images-vsphere-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.gz",
-    "sha256": "f92cdb3070055a4188c695a1d0fa0a7e585bec055f446362a8efd727d3b615e0"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.gz",
+    "sha256": "4caef7fb78059dd37e8a48b5ef7a0692714c41047ac8e6245bad6a1ddc880ce6"
   },
   "images-vsphere-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.zst",
-    "sha256": "7b0732f6199a8a56a7e89fe8af09469efd3fd0fb12318e08a8839565b5ce4636"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.zst",
+    "sha256": "23ac802c3dcdf1988684372d638c86661d4e1bcea897dc0effeddb5550f838a5"
   }
 }
diff --git a/pkgs/applications/networking/cluster/rke2/1_36/versions.nix b/pkgs/applications/networking/cluster/rke2/1_36/versions.nix
index 2ff911116afe..318d04c3ec07 100644
--- a/pkgs/applications/networking/cluster/rke2/1_36/versions.nix
+++ b/pkgs/applications/networking/cluster/rke2/1_36/versions.nix
@@ -1,13 +1,13 @@
 {
-  rke2Version = "1.36.7+rke2r1";
-  rke2Commit = "da9a5622ed79eb349e0af094a3016ed718e56cc5";
-  rke2TarballHash = "sha256-KeN5mrxrDYuoGTw1jpal4umCf1+1NCJtCYXjBQ9d5LI=";
-  rke2VendorHash = "sha256-EnSjU4h1USv5cVMdii/3KfGNpCi9eMwcpA09Gt2Ux4s=";
-  k8sImageTag = "v1.36.7-rke2r1-build20261125";
-  etcdVersion = "v3.6.14-k3s3-build20261127";
+  rke2Version = "1.36.8+rke2r1";
+  rke2Commit = "4a4e41249cbaa3a80cf8cf656cd3f09efec7dda3";
+  rke2TarballHash = "sha256-PGspAkMbCw8jlMS+ezUsHloSG2jTnfz2K53tEse7fSM=";
+  rke2VendorHash = "sha256-ked5LlKCPTPGSSN0Q/94KZIJy+jJYPizAzKWRLshCME=";
+  k8sImageTag = "v1.36.8-rke2r1-build20261209";
+  etcdVersion = "v3.6.17-k3s1-build20261210";
   pauseVersion = "3.10.2";
-  ccmVersion = "v1.36-r2-build20261130";
-  dockerizedVersion = "v1.36.7-rke2r1";
-  helmJobVersion = "v0.14.0-build20261117";
+  ccmVersion = "v1.36-r3-build20261210";
+  dockerizedVersion = "v1.36.8-rke2r1";
+  helmJobVersion = "v0.14.2-build20261207";
   imagesVersions = with builtins; fromJSON (readFile ./images-versions.json);
 }
