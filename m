From: "Maevi" <me@maevi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] k3s_1_37: 1.37.2+k3s1 -> 1.37.3+k3s1
Date: Sun, 13 Dec 2026 16:37:06 +0000
Message-ID: <601924.patch.f65f76cd9499@nixpkgs.nixlore.dev>
In-Reply-To: <601924@nixpkgs.nixlore.dev>
References: <601924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601924/commits/f65f76cd94990e4f33f5a38d9ebc67fd97e66b45
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/k3s-io/k3s/releases/tag/v1.37.3%2Bk3s1

(cherry picked from commit 0b42b6cecfcecb6fcbe3774d4daa816298837c62)
---
 .../cluster/k3s/1_37/chart-versions.nix       |  8 +++----
 .../cluster/k3s/1_37/images-versions.json     | 24 +++++++++----------
 .../networking/cluster/k3s/1_37/versions.nix  | 16 ++++++-------
 3 files changed, 24 insertions(+), 24 deletions(-)

diff --git a/pkgs/applications/networking/cluster/k3s/1_37/chart-versions.nix b/pkgs/applications/networking/cluster/k3s/1_37/chart-versions.nix
index 8039aac6df64..046c8df87d98 100644
--- a/pkgs/applications/networking/cluster/k3s/1_37/chart-versions.nix
+++ b/pkgs/applications/networking/cluster/k3s/1_37/chart-versions.nix
@@ -1,10 +1,10 @@
 {
   traefik-crd = {
-    url = "https://k3s.io/k3s-charts/assets/traefik-crd/traefik-crd-41.6.101+up41.6.1.tgz";
-    sha256 = "0gva0b1qh88i7a9zfzgqij5cbmb04xd4bi91lcmplpcg7p7yq6g5";
+    url = "https://k3s.io/k3s-charts/assets/traefik-crd/traefik-crd-41.6.101+up42.4.1.tgz";
+    sha256 = "0hymjcxcrgpb493r0yd21is9c9k44r1qvnbqfpqf7zwv2jq6g4m4";
   };
   traefik = {
-    url = "https://k3s.io/k3s-charts/assets/traefik/traefik-41.6.101+up41.6.1.tgz";
-    sha256 = "03986iv4w1jlb46fqdm9i658a9qnp2x6b5wrv7n1m65wxk8rdy2q";
+    url = "https://k3s.io/k3s-charts/assets/traefik/traefik-42.4.101+up42.4.1.tgz";
+    sha256 = "1wjqz465s7hi1hcm4kyz102cjxh9xns8wz6nnzacqs3lijxj006h";
   };
 }
diff --git a/pkgs/applications/networking/cluster/k3s/1_37/images-versions.json b/pkgs/applications/networking/cluster/k3s/1_37/images-versions.json
index 7bac8eb6be35..b646261b916e 100644
--- a/pkgs/applications/networking/cluster/k3s/1_37/images-versions.json
+++ b/pkgs/applications/networking/cluster/k3s/1_37/images-versions.json
@@ -1,26 +1,26 @@
 {
   "airgap-images-amd64-tar-gz": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.37.2%2Bk3s1/k3s-airgap-images-amd64.tar.gz",
-    "sha256": "e84634a045b48ba5429fa0769987a362ba32a9196c0c2ca0b63be8f28da19d6c"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.37.3%2Bk3s1/k3s-airgap-images-amd64.tar.gz",
+    "sha256": "d50d75ee2b4ac844a1cd7d303c64c98d238bc0a970d348ff39f37c9744b67f8e"
   },
   "airgap-images-amd64-tar-zst": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.37.2%2Bk3s1/k3s-airgap-images-amd64.tar.zst",
-    "sha256": "35a5af1e69b57b8b627a4f6b1c29ea104209b661067b8c97fd40dc3f860bfcd2"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.37.3%2Bk3s1/k3s-airgap-images-amd64.tar.zst",
+    "sha256": "0dc2fb9892e27f19c72ef640310afa20ee418b653a0049b44dce21bafbd8a308"
   },
   "airgap-images-arm-tar-gz": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.37.2%2Bk3s1/k3s-airgap-images-arm.tar.gz",
-    "sha256": "5b4c007b7e7e4ee7cb645fe9987b00bb5bf8dad5a614bde4c7ddf6594a41dd04"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.37.3%2Bk3s1/k3s-airgap-images-arm.tar.gz",
+    "sha256": "38344944a22c1752b1476aadfb130cfe96267aa989621248f3de17ae9da215cb"
   },
   "airgap-images-arm-tar-zst": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.37.2%2Bk3s1/k3s-airgap-images-arm.tar.zst",
-    "sha256": "91d6e6ee2eecae57542aa65369aadd8c2e02100fca2ea6090c4fe3259dec010a"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.37.3%2Bk3s1/k3s-airgap-images-arm.tar.zst",
+    "sha256": "83c533caac78027de496558d339121de007db6a7436459a7939908cbce4d9b9a"
   },
   "airgap-images-arm64-tar-gz": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.37.2%2Bk3s1/k3s-airgap-images-arm64.tar.gz",
-    "sha256": "6c6f7257a6d568ee3aeb571c60183be1f351b5e65fbc508003661029c7c536cd"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.37.3%2Bk3s1/k3s-airgap-images-arm64.tar.gz",
+    "sha256": "313acd756d55832d5e161e6df812eb9c459f56477ebeda64f3549ae2640e860c"
   },
   "airgap-images-arm64-tar-zst": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.37.2%2Bk3s1/k3s-airgap-images-arm64.tar.zst",
-    "sha256": "ca384f1a77aa83024bd82ad26fa4774971adb038e656a3b5b9af926be445a442"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.37.3%2Bk3s1/k3s-airgap-images-arm64.tar.zst",
+    "sha256": "d1f97e2557ce29a9a0260482549068d1e07e5bb9c3061bca8e72b38174087f84"
   }
 }
diff --git a/pkgs/applications/networking/cluster/k3s/1_37/versions.nix b/pkgs/applications/networking/cluster/k3s/1_37/versions.nix
index 63733cfd0ff5..d467e478355c 100644
--- a/pkgs/applications/networking/cluster/k3s/1_37/versions.nix
+++ b/pkgs/applications/networking/cluster/k3s/1_37/versions.nix
@@ -1,21 +1,21 @@
 {
-  k3sVersion = "1.37.2+k3s1";
-  k3sCommit = "f6973cb850e9b245585363d15bde80904ac862fd";
-  k3sRepoSha256 = "1rm5s428mnzgwssdnzddgzyhqaivgpchg9z3qbw649a83fqbs7wd";
-  k3sVendorHash = "sha256-EQoB6U/pRPJm1RsMo2RdqzeFc2YQ3Lq68b9UDD4shZ4=";
+  k3sVersion = "1.37.3+k3s1";
+  k3sCommit = "77c474604bef328a4fd421fd5161c9ab3acedf32";
+  k3sRepoSha256 = "17x4kbkzlpr4g5wlhj6s9vn1dvjvh50w3vqmhxc73awlp1dm996i";
+  k3sVendorHash = "sha256-cRvb55MsKwwT/YYkJ9uMns7kJPgpCitygyOhpEEvuqs=";
   chartVersions = import ./chart-versions.nix;
   imagesVersions = builtins.fromJSON (builtins.readFile ./images-versions.json);
-  k3sRootVersion = "0.15.3";
-  k3sRootSha256 = "0w1di4wgcqfnphriq9ln9552z8gmlz5f5lzxipgxqwdzqhqb4fcr";
+  k3sRootVersion = "0.15.4";
+  k3sRootSha256 = "0hdw1yxxz54j29d20glfzndl6sslrzkmh31ykq8w8cpzpzqh93n2";
   k3sCNIVersion = "1.9.1-k3s1";
   k3sCNISha256 = "1ggaz0p1c2k94car9d89a05smz3zx32sxn197b1l5kmjcnzdwadh";
   containerdVersion = "2.3.7-k3s1";
   containerdSha256 = "01iwvbnxk4bs53gyhk0w5c9gc8wc856jksa0dsm73iskb5fs8dci";
   containerdPackage = "github.com/k3s-io/containerd/v2";
   criCtlVersion = "1.37.0-k3s1";
-  flannelVersion = "v0.28.10";
+  flannelVersion = "v0.28.11";
   flannelPluginVersion = "v1.9.0-flannel1";
   kubeRouterVersion = "v2.11.1-k3s1";
   criDockerdVersion = "v0.3.19-k3s5";
-  helmJobVersion = "v0.13.3-build20261021";
+  helmJobVersion = "v0.14.0-build20261106";
 }
