From: "Maevi" <me@maevi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] k3s_1_36: 1.36.6+k3s1 -> 1.36.7+k3s1
Date: Sun, 13 Dec 2026 16:37:05 +0000
Message-ID: <601924.patch.2368359cca81@nixpkgs.nixlore.dev>
In-Reply-To: <601924@nixpkgs.nixlore.dev>
References: <601924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601924/commits/2368359cca81e962f4a410dd9dbe67ab3e3623d9
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/k3s-io/k3s/releases/tag/v1.36.7%2Bk3s1

(cherry picked from commit 427c2ffd5fbb9d80d894b43b652ad75d83ab2ebf)
---
 .../cluster/k3s/1_36/chart-versions.nix       |  8 +++----
 .../cluster/k3s/1_36/images-versions.json     | 24 +++++++++----------
 .../networking/cluster/k3s/1_36/versions.nix  | 16 ++++++-------
 3 files changed, 24 insertions(+), 24 deletions(-)

diff --git a/pkgs/applications/networking/cluster/k3s/1_36/chart-versions.nix b/pkgs/applications/networking/cluster/k3s/1_36/chart-versions.nix
index 9e8a7186e97d..361476f85271 100644
--- a/pkgs/applications/networking/cluster/k3s/1_36/chart-versions.nix
+++ b/pkgs/applications/networking/cluster/k3s/1_36/chart-versions.nix
@@ -1,10 +1,10 @@
 {
   traefik-crd = {
-    url = "https://k3s.io/k3s-charts/assets/traefik-crd/traefik-crd-40.1.7+up40.1.0.tgz";
-    sha256 = "0h5h40a8qiahvnpf2fcanw6nhcb5riry3p5ml0xwgcvvymxh0i0f";
+    url = "https://k3s.io/k3s-charts/assets/traefik-crd/traefik-crd-40.1.8+up40.1.0.tgz";
+    sha256 = "0ncs2fa9anmavfazx884d0ah5rgwh9050vapy1zqxdgxm9jnz6i9";
   };
   traefik = {
-    url = "https://k3s.io/k3s-charts/assets/traefik/traefik-40.1.7+up40.1.0.tgz";
-    sha256 = "1r2s2hlck84hfp7bvnyg96qivljm1cghnafyj5a4g275n9fk6m46";
+    url = "https://k3s.io/k3s-charts/assets/traefik/traefik-40.1.8+up40.1.0.tgz";
+    sha256 = "03265ls1h6xfbl6arw2ly12300rmimjxf01xka785ic0ia9kx271";
   };
 }
diff --git a/pkgs/applications/networking/cluster/k3s/1_36/images-versions.json b/pkgs/applications/networking/cluster/k3s/1_36/images-versions.json
index 859b6236700c..ad6ab8c1f9e8 100644
--- a/pkgs/applications/networking/cluster/k3s/1_36/images-versions.json
+++ b/pkgs/applications/networking/cluster/k3s/1_36/images-versions.json
@@ -1,26 +1,26 @@
 {
   "airgap-images-amd64-tar-gz": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.36.6%2Bk3s1/k3s-airgap-images-amd64.tar.gz",
-    "sha256": "e351b57f81be3cc164c9020d97a29f9c873a815f0692a2ba3bba3573916db899"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.36.7%2Bk3s1/k3s-airgap-images-amd64.tar.gz",
+    "sha256": "7a25a3f87681cc4571dd510c8a8dfba7e201e679c62acbf0fb327a2dce66722f"
   },
   "airgap-images-amd64-tar-zst": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.36.6%2Bk3s1/k3s-airgap-images-amd64.tar.zst",
-    "sha256": "b3029b1a682b8597587e89f5b1c48493e579a6ea1d0ec6a9aac718a8c356e5be"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.36.7%2Bk3s1/k3s-airgap-images-amd64.tar.zst",
+    "sha256": "c7b8304be598b57acfe2a992b84e0e51c683ce17f0a609d694405d202689d4a0"
   },
   "airgap-images-arm-tar-gz": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.36.6%2Bk3s1/k3s-airgap-images-arm.tar.gz",
-    "sha256": "6ae456378501ba5711787a37575a7d33502b28049408bf242b057b6b334156a1"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.36.7%2Bk3s1/k3s-airgap-images-arm.tar.gz",
+    "sha256": "aff4f3f7d1970fc0cf53e73d7a0f2d760db0f33de9ac2dcaf1ad24d7ff0947ff"
   },
   "airgap-images-arm-tar-zst": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.36.6%2Bk3s1/k3s-airgap-images-arm.tar.zst",
-    "sha256": "d05366b73a5faa87c03e07657efd86d4c7148fc3def83e8c5dfc43415d476579"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.36.7%2Bk3s1/k3s-airgap-images-arm.tar.zst",
+    "sha256": "bc3849b084548e5cd8b5e3c3e458c17162d77425c43642a7a2e89dc3caae01cc"
   },
   "airgap-images-arm64-tar-gz": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.36.6%2Bk3s1/k3s-airgap-images-arm64.tar.gz",
-    "sha256": "792a18486e54c2a13601d8d01d6b40d1c7a70c5a8e86e6c2d3667a90e144c565"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.36.7%2Bk3s1/k3s-airgap-images-arm64.tar.gz",
+    "sha256": "f8e8c572310966f7a0ba6cb7d094f5a66774719e46545a8a289ac331773ee402"
   },
   "airgap-images-arm64-tar-zst": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.36.6%2Bk3s1/k3s-airgap-images-arm64.tar.zst",
-    "sha256": "881b93edba1b9d91cb0a4ea09ca08298d0f22ec9442ce9a80e697da97945532c"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.36.7%2Bk3s1/k3s-airgap-images-arm64.tar.zst",
+    "sha256": "d81cb3c154ffde6655c19f376cb594efca0393b438fd58f5bd65041d38baab0c"
   }
 }
diff --git a/pkgs/applications/networking/cluster/k3s/1_36/versions.nix b/pkgs/applications/networking/cluster/k3s/1_36/versions.nix
index e2cfe90f94a0..e2a99b427158 100644
--- a/pkgs/applications/networking/cluster/k3s/1_36/versions.nix
+++ b/pkgs/applications/networking/cluster/k3s/1_36/versions.nix
@@ -1,21 +1,21 @@
 {
-  k3sVersion = "1.36.6+k3s1";
-  k3sCommit = "fa45d6a5ad0c9b8fdf90cf6a2eeeafaccfb60709";
-  k3sRepoSha256 = "113829ig3rdfhyw9w1cidg04gx72rwmf38q8fwi8g54a9432xj8z";
-  k3sVendorHash = "sha256-RK5BS+OjOfc3yJTHtn08Qp1lrlAaXevFcizi8FqkuqY=";
+  k3sVersion = "1.36.7+k3s1";
+  k3sCommit = "d20a2d79cff642dac3cf3639c768944f95f4d106";
+  k3sRepoSha256 = "04n1gvpadj0vfpxrrq035rzvbjk65xz1bcha9mp4pr58m0xy1jvh";
+  k3sVendorHash = "sha256-xA+q+4LhqQsXjm+408b+FathDDOOR3eLgh/BIkA5mjw=";
   chartVersions = import ./chart-versions.nix;
   imagesVersions = builtins.fromJSON (builtins.readFile ./images-versions.json);
-  k3sRootVersion = "0.15.3";
-  k3sRootSha256 = "0w1di4wgcqfnphriq9ln9552z8gmlz5f5lzxipgxqwdzqhqb4fcr";
+  k3sRootVersion = "0.15.4";
+  k3sRootSha256 = "0hdw1yxxz54j29d20glfzndl6sslrzkmh31ykq8w8cpzpzqh93n2";
   k3sCNIVersion = "1.9.1-k3s1";
   k3sCNISha256 = "1ggaz0p1c2k94car9d89a05smz3zx32sxn197b1l5kmjcnzdwadh";
   containerdVersion = "2.3.7-k3s1.36";
   containerdSha256 = "0y1bcf9wij1ps4n98l0ydpdh4lxrdabmcwwkbis6gvp45v1kaar2";
   containerdPackage = "github.com/k3s-io/containerd/v2";
   criCtlVersion = "1.36.0-k3s1";
-  flannelVersion = "v0.28.10";
+  flannelVersion = "v0.28.11";
   flannelPluginVersion = "v1.9.0-flannel1";
   kubeRouterVersion = "v2.11.1-k3s1";
   criDockerdVersion = "v0.3.19-k3s5";
-  helmJobVersion = "v0.13.3-build20261021";
+  helmJobVersion = "v0.14.0-build20261106";
 }
