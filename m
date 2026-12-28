From: "rorosen" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] rke2_1_36: 1.36.6+rke2r1 -> 1.36.8+rke2r1
Date: Mon, 28 Dec 2026 17:10:14 +0000
Message-ID: <608586.patch.3e965ac9868c@nixpkgs.nixlore.dev>
In-Reply-To: <608586@nixpkgs.nixlore.dev>
References: <608586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608586/commits/3e965ac9868ce248010f711a484ba7280595f63a
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228171014.QzVnjMKolHJWD0TOv4zQ-rfzf3mAE56lMzLhJkgniQw@z>

https://github.com/rancher/rke2/releases/tag/v1.36.8%2Brke2r1

Not-cherry-picked-because: 1.36.7+rke2r1 skipped on release-26.11
---
 .../cluster/rke2/1_36/images-versions.json    | 136 +++++++++---------
 .../networking/cluster/rke2/1_36/versions.nix |  18 +--
 2 files changed, 77 insertions(+), 77 deletions(-)

diff --git a/pkgs/applications/networking/cluster/rke2/1_36/images-versions.json b/pkgs/applications/networking/cluster/rke2/1_36/images-versions.json
index 057ca9138cee..733c3948c5fd 100644
--- a/pkgs/applications/networking/cluster/rke2/1_36/images-versions.json
+++ b/pkgs/applications/networking/cluster/rke2/1_36/images-versions.json
@@ -1,138 +1,138 @@
 {
   "images-calico-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-calico.linux-amd64.tar.gz",
-    "sha256": "517d85f71233250628aa5fac343cf800f86e56a9e0276bccd2750045e43dd816"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-calico.linux-amd64.tar.gz",
+    "sha256": "bc11cb68f48c15cc2e1b07a32cbdddcaccadcc93e4555a635ece57c21063bcec"
   },
   "images-calico-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-calico.linux-amd64.tar.zst",
-    "sha256": "84dcf2bf011f60778709397f82b2aa0840af7ef3a3c8d79d24f187024a38cb63"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-calico.linux-amd64.tar.zst",
+    "sha256": "6889a5428f6b4a14cbb78156dc730e270180d9e6dc8ed557f646b82a407dfff4"
   },
   "images-calico-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-calico.linux-arm64.tar.gz",
-    "sha256": "c6fd7cf7c784cf5e841ea65f99b2d92eef9535be5e7fa5d25bfd6bcac7fea766"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-calico.linux-arm64.tar.gz",
+    "sha256": "6671c89a3999bd0d8f26c8b20967d56720ca960d222ed60809a690fa12b60ac9"
   },
   "images-calico-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-calico.linux-arm64.tar.zst",
-    "sha256": "a34f79b51b88d628ffb0c32a5b33208f446ebcd33cff62947d9a69de045011e6"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-calico.linux-arm64.tar.zst",
+    "sha256": "b4083e2845ccc9f2fedc848be43a64ea69faf338e703eb5bda666b9bd874d141"
   },
   "images-canal-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-canal.linux-amd64.tar.gz",
-    "sha256": "e31fcd893574e0e84b6040aacb8d04d3d1adcb7a52d6083dfb59bd9e2f4e8282"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-canal.linux-amd64.tar.gz",
+    "sha256": "ad7f3b775ed204b16530876c0db9aafe0cd71d40d85a091f7b93c5fe64e409b4"
   },
   "images-canal-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-canal.linux-amd64.tar.zst",
-    "sha256": "40a09eb8460e27e79dc13247517445c9d94461ef5078ef9e4d7fe1f95aced8b0"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-canal.linux-amd64.tar.zst",
+    "sha256": "efe0790503090387ac95b0ada60b4283b7ead37b66a1c34e804d1f650fa5daa5"
   },
   "images-canal-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-canal.linux-arm64.tar.gz",
-    "sha256": "c63a98e4c510cda25b5b333e3d6082100cee9bf62f0283915fac025d0038609b"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-canal.linux-arm64.tar.gz",
+    "sha256": "4e0ed7b2fc1890923001e702fa7d8fea3b2714dcc1cca983ff3b7ecdd2d8b762"
   },
   "images-canal-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-canal.linux-arm64.tar.zst",
-    "sha256": "deb2e4bce4613633897bf4fd41c0941bc73dfee195f04aad96d138a1d186c537"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-canal.linux-arm64.tar.zst",
+    "sha256": "9f92ea0bb544730ee878d06bd02030143ccedceaaf78452eb9f8efe6bcaa0914"
   },
   "images-cilium-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-cilium.linux-amd64.tar.gz",
-    "sha256": "a5757f746a1832e5bc9dcd7d9b169d74490999e16f2f3fef2c341d1ac0a941d7"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-cilium.linux-amd64.tar.gz",
+    "sha256": "490ef3f1d3a6a7eca14c62f88730437db3099811ba1b2cca63d5581c6a817671"
   },
   "images-cilium-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-cilium.linux-amd64.tar.zst",
-    "sha256": "04aa045621637a45bbbd4bc86b7aeafbf341ab04172801eb50a7d2e1914295be"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-cilium.linux-amd64.tar.zst",
+    "sha256": "0188e27f42d9b4dfc9c6a9d743956c828f70a325580b7a7c47220019e369ef93"
   },
   "images-cilium-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-cilium.linux-arm64.tar.gz",
-    "sha256": "b09938073f8a4683dafdb09c03f9aef0e998c75a329660a351786a235c7629ba"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-cilium.linux-arm64.tar.gz",
+    "sha256": "a08e53f8df8fcef878cfa2e00206f2777937ede539d5af9d1ad400d56e56b1ba"
   },
   "images-cilium-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-cilium.linux-arm64.tar.zst",
-    "sha256": "898496f2146cdc664b3656140ca23a87571c1c969b2323afedfaef02f28dae63"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-cilium.linux-arm64.tar.zst",
+    "sha256": "a29c8af21d9aaf7e938bca806661fa228f991b735207c4201f6649304c0ff855"
   },
   "images-core-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-core.linux-amd64.tar.gz",
-    "sha256": "f29ef6c5e3ffea44022206441b70c5178ad4a0a2fef76e65702786cd52b91a70"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-core.linux-amd64.tar.gz",
+    "sha256": "62823b67f32a5e2919bcec112181eaa9afb4e69aa233cc9e74fb9458b7e4c9d5"
   },
   "images-core-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-core.linux-amd64.tar.zst",
-    "sha256": "58c153e94944039fc05b8e23de9e8f489df049519e55dd33e5790bf5ae19a217"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-core.linux-amd64.tar.zst",
+    "sha256": "1d9a56a96c92a9683417236c436b06014f25924b39af39b93c7f314f9c01ddac"
   },
   "images-core-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-core.linux-arm64.tar.gz",
-    "sha256": "db092e294073ad605ef4afa6dc4d03dfd598a2b8a149c389e468cff7fd6d8b1f"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-core.linux-arm64.tar.gz",
+    "sha256": "a27d84788730bb3741024dddaa5ce908e7b640c85903f2e466a9dd44e0728ee3"
   },
   "images-core-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-core.linux-arm64.tar.zst",
-    "sha256": "ff198bb9d9a0a73d273cf185af30abd03dfd92d5b3b7feec47d7aa34fe0f5563"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-core.linux-arm64.tar.zst",
+    "sha256": "0db97112099eaf75ba6125c770ab52d1afb390684e9e234ed543b01026798f8f"
   },
   "images-flannel-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-flannel.linux-amd64.tar.gz",
-    "sha256": "d9c6c809096dcba6faf7224cf12ac359787215b0798dfa1e41baf274bfe2f38e"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-flannel.linux-amd64.tar.gz",
+    "sha256": "4f10835cfc5035e4a6a751eb87d8333aa86a388488b00ea4aab1ba2b4e8d7139"
   },
   "images-flannel-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-flannel.linux-amd64.tar.zst",
-    "sha256": "78e373b5ccadab4d3ee51716753e35c0e0fe19806a78e248cc9e060d4d2fc281"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-flannel.linux-amd64.tar.zst",
+    "sha256": "c8a4ef9f33d2f6093ed40bf5e84f166e467d4deb17ea0559bd6ed2e65dc25f71"
   },
   "images-flannel-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-flannel.linux-arm64.tar.gz",
-    "sha256": "27f2c14e511f01d53fdccb5c5bb05113c46d3b798a08a2ca5ad0507a02154411"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-flannel.linux-arm64.tar.gz",
+    "sha256": "1a5305407f373c90ce80ce3c316f23bba435b440e9cdde1e62c6abf71662bfd2"
   },
   "images-flannel-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-flannel.linux-arm64.tar.zst",
-    "sha256": "dbf281828ed91b662489575bbc1f4516b2ad2038faa269690d563f80e1011796"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-flannel.linux-arm64.tar.zst",
+    "sha256": "2edd5d762ae81e6efa2d559aca869756df997a5aba50153ecca7fbdefeb3255b"
   },
   "images-harvester-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-harvester.linux-amd64.tar.gz",
-    "sha256": "1606a06cacb752661ee77aafde942e1ba9669d6c500fdfc0ab9c1556f96d1a65"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-harvester.linux-amd64.tar.gz",
+    "sha256": "4bed53b68f88b7a34e4285fceb73f2116bd36f270152dd10423ea2c5901ae1ad"
   },
   "images-harvester-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-harvester.linux-amd64.tar.zst",
-    "sha256": "343f7bb5c7209ba06ff5b8cd7805f7bf8097301bacc751aeea0bf53fcc60bcfa"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-harvester.linux-amd64.tar.zst",
+    "sha256": "27a8a2649bd8972711f02ce9886f03f231496b3b49cd162ca3db6fe324cfa439"
   },
   "images-harvester-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-harvester.linux-arm64.tar.gz",
-    "sha256": "342120cd80579e2364bb9df83eac5ece74eeb325981925d0443a6e9b05682309"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-harvester.linux-arm64.tar.gz",
+    "sha256": "cc7105079de340f649861f9899e2d20dd6dcabdee29b80161accd4e8b74b2066"
   },
   "images-harvester-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-harvester.linux-arm64.tar.zst",
-    "sha256": "a362d625c2c62996ded04358b65c2aa51bc5f767973669c3aa3da7e0a7aa07d1"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-harvester.linux-arm64.tar.zst",
+    "sha256": "fd6a905688953af9d96c2c2f02b6ffd01ec73f09fe9f7569f9a89ec5a4ba951e"
   },
   "images-ingress-nginx-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-ingress-nginx.linux-amd64.tar.gz",
-    "sha256": "f43e2f489d3172d76475c4084ee7b0fa69c953d5b54c744bd77d0796ed758a1a"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-ingress-nginx.linux-amd64.tar.gz",
+    "sha256": "22ac87dcc7b8a11993b090668bf80400f951e0cad02a9e268b87d9ed21dd080c"
   },
   "images-ingress-nginx-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-ingress-nginx.linux-amd64.tar.zst",
-    "sha256": "81fa115487aeab7cfeb01ff20077dc01f6afc1f2a844c41c9efd05502f81bfd2"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-ingress-nginx.linux-amd64.tar.zst",
+    "sha256": "eee62db74fa50360b3badccd9f2aba1c373b6c2af63665cba359858d517a90dd"
   },
   "images-ingress-nginx-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-ingress-nginx.linux-arm64.tar.gz",
-    "sha256": "1719ad1643484434244f22ed543b7f4c0c0608859264cd35f17e6dd70d5068f5"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-ingress-nginx.linux-arm64.tar.gz",
+    "sha256": "dfa82e9130fd8f62d15ca6b64e740d8e4a8cb72376fb926cd7b028bb4e5ea790"
   },
   "images-ingress-nginx-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-ingress-nginx.linux-arm64.tar.zst",
-    "sha256": "363f42d83118e3398e72996f6b42477230000ffd50d93fdda570140ea020539b"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-ingress-nginx.linux-arm64.tar.zst",
+    "sha256": "ae55e099bc706ff46166843107097f61518d3c0a7832c3f71ba1171e4506d497"
   },
   "images-multus-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-multus.linux-amd64.tar.gz",
-    "sha256": "544769a33e6e6bb1a58fe7deaf3dba77694d68e923ac871b1d62423d89ba675e"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-multus.linux-amd64.tar.gz",
+    "sha256": "fd13c7051b1e21b5b8efebdf9431e5db91d62c0843d77245c332ece0c711df9e"
   },
   "images-multus-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-multus.linux-amd64.tar.zst",
-    "sha256": "d2d51aff51b71b0149d835e35fc559e99cb8588139ffeb71ca8d7839861c637e"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-multus.linux-amd64.tar.zst",
+    "sha256": "e9185a0b77a6cbfcd19540dd62f85e4bce9383d55285f93ff2684874c4bc862d"
   },
   "images-multus-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-multus.linux-arm64.tar.gz",
-    "sha256": "889272971aab973788adfb5714c5bee83065a1c7292288406abfd69590e5e121"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-multus.linux-arm64.tar.gz",
+    "sha256": "6fee87a9f308c777723a28540a1d0ae4b554940d1889d155d167c5c715a550f6"
   },
   "images-multus-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-multus.linux-arm64.tar.zst",
-    "sha256": "40bf97c74961f837623e26a0b77c973ad82ea41145849d77629633a53de84d6f"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-multus.linux-arm64.tar.zst",
+    "sha256": "40b457248cfb42153b50c58a0fe802d6b6ae7d6c278068483a99a48562f86549"
   },
   "images-vsphere-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.gz",
-    "sha256": "d1d8aff302b22b9f4dad4ccd59950d49483e49b0d155496be696498c96fa11a7"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.gz",
+    "sha256": "4caef7fb78059dd37e8a48b5ef7a0692714c41047ac8e6245bad6a1ddc880ce6"
   },
   "images-vsphere-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.zst",
-    "sha256": "5eb684df1f505d215a0d5633c31001bda8bd48bb0d26373911cd899c89dbba3a"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.8%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.zst",
+    "sha256": "23ac802c3dcdf1988684372d638c86661d4e1bcea897dc0effeddb5550f838a5"
   }
 }
diff --git a/pkgs/applications/networking/cluster/rke2/1_36/versions.nix b/pkgs/applications/networking/cluster/rke2/1_36/versions.nix
index bc260ae8f31a..318d04c3ec07 100644
--- a/pkgs/applications/networking/cluster/rke2/1_36/versions.nix
+++ b/pkgs/applications/networking/cluster/rke2/1_36/versions.nix
@@ -1,13 +1,13 @@
 {
-  rke2Version = "1.36.6+rke2r1";
-  rke2Commit = "5ee7cd3b0e66d839e5a2dcdca7a5f2020c51ff3c";
-  rke2TarballHash = "sha256-KMMYsNBUj61RFslPEo5GfZs5hOhu2Kl6NRbGiBWDpEU=";
-  rke2VendorHash = "sha256-Uq394zVKm/6uXy3fCx8iOYHqDiwnBhFlj/DeI7TRjjk=";
-  k8sImageTag = "v1.36.6-rke2r1-build20261029";
-  etcdVersion = "v3.6.14-k3s3-build20261020";
+  rke2Version = "1.36.8+rke2r1";
+  rke2Commit = "4a4e41249cbaa3a80cf8cf656cd3f09efec7dda3";
+  rke2TarballHash = "sha256-PGspAkMbCw8jlMS+ezUsHloSG2jTnfz2K53tEse7fSM=";
+  rke2VendorHash = "sha256-ked5LlKCPTPGSSN0Q/94KZIJy+jJYPizAzKWRLshCME=";
+  k8sImageTag = "v1.36.8-rke2r1-build20261209";
+  etcdVersion = "v3.6.17-k3s1-build20261210";
   pauseVersion = "3.10.2";
-  ccmVersion = "v1.36.6-0.20261016153003-c2fdd7c56c2c-build20261021";
-  dockerizedVersion = "v1.36.6-rke2r1";
-  helmJobVersion = "v0.13.3-build20261021";
+  ccmVersion = "v1.36-r3-build20261210";
+  dockerizedVersion = "v1.36.8-rke2r1";
+  helmJobVersion = "v0.14.2-build20261207";
   imagesVersions = with builtins; fromJSON (readFile ./images-versions.json);
 }
