From: "rorosen" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] rke2_1_36: 1.36.6+rke2r1 -> 1.36.7+rke2r1
Date: Sun, 13 Dec 2026 16:25:55 +0000
Message-ID: <601916.patch.dc708fc20e29@nixpkgs.nixlore.dev>
In-Reply-To: <601916@nixpkgs.nixlore.dev>
References: <601916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601916/commits/dc708fc20e29780dfa9a8d33a95f6210b16be661
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cluster/rke2/1_36/images-versions.json    | 136 +++++++++---------
 .../networking/cluster/rke2/1_36/versions.nix |  18 +--
 2 files changed, 77 insertions(+), 77 deletions(-)

diff --git a/pkgs/applications/networking/cluster/rke2/1_36/images-versions.json b/pkgs/applications/networking/cluster/rke2/1_36/images-versions.json
index 057ca9138cee..3872d75be268 100644
--- a/pkgs/applications/networking/cluster/rke2/1_36/images-versions.json
+++ b/pkgs/applications/networking/cluster/rke2/1_36/images-versions.json
@@ -1,138 +1,138 @@
 {
   "images-calico-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-calico.linux-amd64.tar.gz",
-    "sha256": "517d85f71233250628aa5fac343cf800f86e56a9e0276bccd2750045e43dd816"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-calico.linux-amd64.tar.gz",
+    "sha256": "5c729024163fe3ecabdce7ff31026118469439694ab5b90dd2c66bdb9c5f3653"
   },
   "images-calico-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-calico.linux-amd64.tar.zst",
-    "sha256": "84dcf2bf011f60778709397f82b2aa0840af7ef3a3c8d79d24f187024a38cb63"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-calico.linux-amd64.tar.zst",
+    "sha256": "5d43639c6b8fcd1d48939572505845d391b02fdf5569a11bdf86d2e1404e3b99"
   },
   "images-calico-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-calico.linux-arm64.tar.gz",
-    "sha256": "c6fd7cf7c784cf5e841ea65f99b2d92eef9535be5e7fa5d25bfd6bcac7fea766"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-calico.linux-arm64.tar.gz",
+    "sha256": "244ce378e349c8d9ae5575ca33d4dbf5e68d1c8de91c9d3bfd0426802dffacbe"
   },
   "images-calico-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-calico.linux-arm64.tar.zst",
-    "sha256": "a34f79b51b88d628ffb0c32a5b33208f446ebcd33cff62947d9a69de045011e6"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-calico.linux-arm64.tar.zst",
+    "sha256": "0cd6061c468b6dca37bbdb5897fba52b1ed46a8981ea2bd90423e623b64d88c8"
   },
   "images-canal-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-canal.linux-amd64.tar.gz",
-    "sha256": "e31fcd893574e0e84b6040aacb8d04d3d1adcb7a52d6083dfb59bd9e2f4e8282"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-canal.linux-amd64.tar.gz",
+    "sha256": "041f17a14c7debf794044713d3a62c0425b2bbac4a8014aaa691a4b63a63edb0"
   },
   "images-canal-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-canal.linux-amd64.tar.zst",
-    "sha256": "40a09eb8460e27e79dc13247517445c9d94461ef5078ef9e4d7fe1f95aced8b0"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-canal.linux-amd64.tar.zst",
+    "sha256": "bb5488c13ee3cda3ce5161a6da36ac6c4935293d0ed79c215700c73c6a149fc9"
   },
   "images-canal-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-canal.linux-arm64.tar.gz",
-    "sha256": "c63a98e4c510cda25b5b333e3d6082100cee9bf62f0283915fac025d0038609b"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-canal.linux-arm64.tar.gz",
+    "sha256": "4ff358a7cd07dbf419c57694ec0f9425728e44ece817d42e503dfb4f205a9b9a"
   },
   "images-canal-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-canal.linux-arm64.tar.zst",
-    "sha256": "deb2e4bce4613633897bf4fd41c0941bc73dfee195f04aad96d138a1d186c537"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-canal.linux-arm64.tar.zst",
+    "sha256": "e834e3999132a02c7334826da66f82fb026bdced7c74b831a92d635bfd41b359"
   },
   "images-cilium-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-cilium.linux-amd64.tar.gz",
-    "sha256": "a5757f746a1832e5bc9dcd7d9b169d74490999e16f2f3fef2c341d1ac0a941d7"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-cilium.linux-amd64.tar.gz",
+    "sha256": "9e24ecf33ca40363946ddb259b49f652722af6012096c34d0021c2a6ed0b2c5e"
   },
   "images-cilium-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-cilium.linux-amd64.tar.zst",
-    "sha256": "04aa045621637a45bbbd4bc86b7aeafbf341ab04172801eb50a7d2e1914295be"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-cilium.linux-amd64.tar.zst",
+    "sha256": "a5f68758508bcb55468e7043ec0acbeeecc3f35fd6b964c0433304adea7c8dec"
   },
   "images-cilium-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-cilium.linux-arm64.tar.gz",
-    "sha256": "b09938073f8a4683dafdb09c03f9aef0e998c75a329660a351786a235c7629ba"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-cilium.linux-arm64.tar.gz",
+    "sha256": "b8660418d33bb8e56f94db276fc25bb280fbf06da412a012f3629442133123e2"
   },
   "images-cilium-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-cilium.linux-arm64.tar.zst",
-    "sha256": "898496f2146cdc664b3656140ca23a87571c1c969b2323afedfaef02f28dae63"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-cilium.linux-arm64.tar.zst",
+    "sha256": "a82a1a3f74e720104a501c4615d2856ab2a4b0ebec1ff9ad17ebe61127185fd9"
   },
   "images-core-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-core.linux-amd64.tar.gz",
-    "sha256": "f29ef6c5e3ffea44022206441b70c5178ad4a0a2fef76e65702786cd52b91a70"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-core.linux-amd64.tar.gz",
+    "sha256": "8675c82ca25830c08767cf8577e0d2eded389b9b7e1d4f74654165d4ece5178f"
   },
   "images-core-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-core.linux-amd64.tar.zst",
-    "sha256": "58c153e94944039fc05b8e23de9e8f489df049519e55dd33e5790bf5ae19a217"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-core.linux-amd64.tar.zst",
+    "sha256": "9994d813910492ae3f243c115673b30f0b146acc3e8ea3620978c18366951ae0"
   },
   "images-core-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-core.linux-arm64.tar.gz",
-    "sha256": "db092e294073ad605ef4afa6dc4d03dfd598a2b8a149c389e468cff7fd6d8b1f"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-core.linux-arm64.tar.gz",
+    "sha256": "20fad76223e2f86fcd39235c3fa51296e70c23204e63e95b38f013e3ae688c36"
   },
   "images-core-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-core.linux-arm64.tar.zst",
-    "sha256": "ff198bb9d9a0a73d273cf185af30abd03dfd92d5b3b7feec47d7aa34fe0f5563"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-core.linux-arm64.tar.zst",
+    "sha256": "e5d4cb5a0041f882d038bdd3c17d7660dbfecdfe881465270dd71ebd92317da1"
   },
   "images-flannel-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-flannel.linux-amd64.tar.gz",
-    "sha256": "d9c6c809096dcba6faf7224cf12ac359787215b0798dfa1e41baf274bfe2f38e"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-flannel.linux-amd64.tar.gz",
+    "sha256": "eac53e2422b392adafd92eb97b2c2d5c0bd43acd75d914e9c90bff8765bbe838"
   },
   "images-flannel-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-flannel.linux-amd64.tar.zst",
-    "sha256": "78e373b5ccadab4d3ee51716753e35c0e0fe19806a78e248cc9e060d4d2fc281"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-flannel.linux-amd64.tar.zst",
+    "sha256": "4ab50d20d40120ebc5633e9972f10b724e3ab5ede6d328c852be169c0c220c98"
   },
   "images-flannel-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-flannel.linux-arm64.tar.gz",
-    "sha256": "27f2c14e511f01d53fdccb5c5bb05113c46d3b798a08a2ca5ad0507a02154411"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-flannel.linux-arm64.tar.gz",
+    "sha256": "a199a91a41232087934d9714cee8000e6250073d55940040f2eef17daff2ea7e"
   },
   "images-flannel-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-flannel.linux-arm64.tar.zst",
-    "sha256": "dbf281828ed91b662489575bbc1f4516b2ad2038faa269690d563f80e1011796"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-flannel.linux-arm64.tar.zst",
+    "sha256": "aba6bc99b1db4bd1084e9665d8da33fa12b041da6624a893078391ee1a39210f"
   },
   "images-harvester-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-harvester.linux-amd64.tar.gz",
-    "sha256": "1606a06cacb752661ee77aafde942e1ba9669d6c500fdfc0ab9c1556f96d1a65"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-harvester.linux-amd64.tar.gz",
+    "sha256": "2ac42f573c7a9932a1433621f54ffa402cb032358df5998eccbff5bc090d3955"
   },
   "images-harvester-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-harvester.linux-amd64.tar.zst",
-    "sha256": "343f7bb5c7209ba06ff5b8cd7805f7bf8097301bacc751aeea0bf53fcc60bcfa"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-harvester.linux-amd64.tar.zst",
+    "sha256": "05c6681a06889d88c338b836d84767fa8f7499dd328c786eb53c6c6b1784e470"
   },
   "images-harvester-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-harvester.linux-arm64.tar.gz",
-    "sha256": "342120cd80579e2364bb9df83eac5ece74eeb325981925d0443a6e9b05682309"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-harvester.linux-arm64.tar.gz",
+    "sha256": "62f1146c231bd8d2ae5701cc1c0543a3923fe2e259eb32e568ccec5138396487"
   },
   "images-harvester-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-harvester.linux-arm64.tar.zst",
-    "sha256": "a362d625c2c62996ded04358b65c2aa51bc5f767973669c3aa3da7e0a7aa07d1"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-harvester.linux-arm64.tar.zst",
+    "sha256": "e87ab4cb14202d2e16b744c1117bec19184b9729727a4e0d61286fb89ae5ca36"
   },
   "images-ingress-nginx-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-ingress-nginx.linux-amd64.tar.gz",
-    "sha256": "f43e2f489d3172d76475c4084ee7b0fa69c953d5b54c744bd77d0796ed758a1a"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-ingress-nginx.linux-amd64.tar.gz",
+    "sha256": "56059d104c990f0db5bdb0505bd661ca5e68ccad9b9398ff4cd26d090e056421"
   },
   "images-ingress-nginx-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-ingress-nginx.linux-amd64.tar.zst",
-    "sha256": "81fa115487aeab7cfeb01ff20077dc01f6afc1f2a844c41c9efd05502f81bfd2"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-ingress-nginx.linux-amd64.tar.zst",
+    "sha256": "eee62db74fa50360b3badccd9f2aba1c373b6c2af63665cba359858d517a90dd"
   },
   "images-ingress-nginx-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-ingress-nginx.linux-arm64.tar.gz",
-    "sha256": "1719ad1643484434244f22ed543b7f4c0c0608859264cd35f17e6dd70d5068f5"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-ingress-nginx.linux-arm64.tar.gz",
+    "sha256": "cfda40ea3b4c31e33f06207e2b6f9cb3da21788d39ffc8fa77674252a899982a"
   },
   "images-ingress-nginx-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-ingress-nginx.linux-arm64.tar.zst",
-    "sha256": "363f42d83118e3398e72996f6b42477230000ffd50d93fdda570140ea020539b"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-ingress-nginx.linux-arm64.tar.zst",
+    "sha256": "ae55e099bc706ff46166843107097f61518d3c0a7832c3f71ba1171e4506d497"
   },
   "images-multus-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-multus.linux-amd64.tar.gz",
-    "sha256": "544769a33e6e6bb1a58fe7deaf3dba77694d68e923ac871b1d62423d89ba675e"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-multus.linux-amd64.tar.gz",
+    "sha256": "b245ae785e1687ab3cdc6c661a0faa23aac1da37c0fd6131b13fdab3c8717ea4"
   },
   "images-multus-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-multus.linux-amd64.tar.zst",
-    "sha256": "d2d51aff51b71b0149d835e35fc559e99cb8588139ffeb71ca8d7839861c637e"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-multus.linux-amd64.tar.zst",
+    "sha256": "bab0d22ac011bcad1a65ab787442e46275b9e156f147e43b5f2a82ab261175d0"
   },
   "images-multus-linux-arm64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-multus.linux-arm64.tar.gz",
-    "sha256": "889272971aab973788adfb5714c5bee83065a1c7292288406abfd69590e5e121"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-multus.linux-arm64.tar.gz",
+    "sha256": "0288b7655baed1f4a63522e87a4b70339a758893585bdae57e12eefdd1433918"
   },
   "images-multus-linux-arm64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-multus.linux-arm64.tar.zst",
-    "sha256": "40bf97c74961f837623e26a0b77c973ad82ea41145849d77629633a53de84d6f"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-multus.linux-arm64.tar.zst",
+    "sha256": "d06c94a6754b6eda70ef542f668526170226c01362ce8036abc93ebc9b2ef2df"
   },
   "images-vsphere-linux-amd64-tar-gz": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.gz",
-    "sha256": "d1d8aff302b22b9f4dad4ccd59950d49483e49b0d155496be696498c96fa11a7"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.gz",
+    "sha256": "f92cdb3070055a4188c695a1d0fa0a7e585bec055f446362a8efd727d3b615e0"
   },
   "images-vsphere-linux-amd64-tar-zst": {
-    "url": "https://github.com/rancher/rke2/releases/download/v1.36.6%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.zst",
-    "sha256": "5eb684df1f505d215a0d5633c31001bda8bd48bb0d26373911cd899c89dbba3a"
+    "url": "https://github.com/rancher/rke2/releases/download/v1.36.7%2Brke2r1/rke2-images-vsphere.linux-amd64.tar.zst",
+    "sha256": "7b0732f6199a8a56a7e89fe8af09469efd3fd0fb12318e08a8839565b5ce4636"
   }
 }
diff --git a/pkgs/applications/networking/cluster/rke2/1_36/versions.nix b/pkgs/applications/networking/cluster/rke2/1_36/versions.nix
index bc260ae8f31a..2ff911116afe 100644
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
+  rke2Version = "1.36.7+rke2r1";
+  rke2Commit = "da9a5622ed79eb349e0af094a3016ed718e56cc5";
+  rke2TarballHash = "sha256-KeN5mrxrDYuoGTw1jpal4umCf1+1NCJtCYXjBQ9d5LI=";
+  rke2VendorHash = "sha256-EnSjU4h1USv5cVMdii/3KfGNpCi9eMwcpA09Gt2Ux4s=";
+  k8sImageTag = "v1.36.7-rke2r1-build20261125";
+  etcdVersion = "v3.6.14-k3s3-build20261127";
   pauseVersion = "3.10.2";
-  ccmVersion = "v1.36.6-0.20261016153003-c2fdd7c56c2c-build20261021";
-  dockerizedVersion = "v1.36.6-rke2r1";
-  helmJobVersion = "v0.13.3-build20261021";
+  ccmVersion = "v1.36-r2-build20261130";
+  dockerizedVersion = "v1.36.7-rke2r1";
+  helmJobVersion = "v0.14.0-build20261117";
   imagesVersions = with builtins; fromJSON (readFile ./images-versions.json);
 }
