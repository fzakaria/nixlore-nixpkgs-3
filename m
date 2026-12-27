From: "rorosen" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] k3s_1_36: 1.36.7+k3s1 -> 1.36.8+k3s1
Date: Sun, 27 Dec 2026 16:21:58 +0000
Message-ID: <608122.patch.9960cc350513@nixpkgs.nixlore.dev>
In-Reply-To: <608122@nixpkgs.nixlore.dev>
References: <608122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608122/commits/9960cc3505131a26d199cce8904dea476d9c1a1f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/k3s-io/k3s/releases/tag/v1.36.8%2Bk3s1

(cherry picked from commit e5c5e631933a17fdda23d05df7e7004279db4fd8)
---
 .../cluster/k3s/1_36/chart-versions.nix       |  8 +++----
 .../cluster/k3s/1_36/images-versions.json     | 24 +++++++++----------
 .../networking/cluster/k3s/1_36/versions.nix  | 20 ++++++++--------
 3 files changed, 26 insertions(+), 26 deletions(-)

diff --git a/pkgs/applications/networking/cluster/k3s/1_36/chart-versions.nix b/pkgs/applications/networking/cluster/k3s/1_36/chart-versions.nix
index 361476f85271..08c036f0f708 100644
--- a/pkgs/applications/networking/cluster/k3s/1_36/chart-versions.nix
+++ b/pkgs/applications/networking/cluster/k3s/1_36/chart-versions.nix
@@ -1,10 +1,10 @@
 {
   traefik-crd = {
-    url = "https://k3s.io/k3s-charts/assets/traefik-crd/traefik-crd-40.1.8+up40.1.0.tgz";
-    sha256 = "0ncs2fa9anmavfazx884d0ah5rgwh9050vapy1zqxdgxm9jnz6i9";
+    url = "https://k3s.io/k3s-charts/assets/traefik-crd/traefik-crd-40.1.10+up40.1.0.tgz";
+    sha256 = "0lqlwy50ai2g40nqd0ixbdalbncj66liaf5xj55dsg5834qk4nz0";
   };
   traefik = {
-    url = "https://k3s.io/k3s-charts/assets/traefik/traefik-40.1.8+up40.1.0.tgz";
-    sha256 = "03265ls1h6xfbl6arw2ly12300rmimjxf01xka785ic0ia9kx271";
+    url = "https://k3s.io/k3s-charts/assets/traefik/traefik-40.1.10+up40.1.0.tgz";
+    sha256 = "0gmlg244v734raj7hbl702axa640y52fxgccksbprxkqf5hf41bm";
   };
 }
diff --git a/pkgs/applications/networking/cluster/k3s/1_36/images-versions.json b/pkgs/applications/networking/cluster/k3s/1_36/images-versions.json
index ad6ab8c1f9e8..a90a33b577fb 100644
--- a/pkgs/applications/networking/cluster/k3s/1_36/images-versions.json
+++ b/pkgs/applications/networking/cluster/k3s/1_36/images-versions.json
@@ -1,26 +1,26 @@
 {
   "airgap-images-amd64-tar-gz": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.36.7%2Bk3s1/k3s-airgap-images-amd64.tar.gz",
-    "sha256": "7a25a3f87681cc4571dd510c8a8dfba7e201e679c62acbf0fb327a2dce66722f"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.36.8%2Bk3s1/k3s-airgap-images-amd64.tar.gz",
+    "sha256": "cba23713d03ceaeed30442563791b3273b13cdc86680580676a7bf27ea0217d0"
   },
   "airgap-images-amd64-tar-zst": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.36.7%2Bk3s1/k3s-airgap-images-amd64.tar.zst",
-    "sha256": "c7b8304be598b57acfe2a992b84e0e51c683ce17f0a609d694405d202689d4a0"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.36.8%2Bk3s1/k3s-airgap-images-amd64.tar.zst",
+    "sha256": "f4d8b877350eac327e5851826317efc9e884339d558bc842d28a112f4230b3e6"
   },
   "airgap-images-arm-tar-gz": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.36.7%2Bk3s1/k3s-airgap-images-arm.tar.gz",
-    "sha256": "aff4f3f7d1970fc0cf53e73d7a0f2d760db0f33de9ac2dcaf1ad24d7ff0947ff"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.36.8%2Bk3s1/k3s-airgap-images-arm.tar.gz",
+    "sha256": "a12bae1ca1622d988f2e0bf79e36436b58db0cc00eaca6b02e2eeb3155207fa6"
   },
   "airgap-images-arm-tar-zst": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.36.7%2Bk3s1/k3s-airgap-images-arm.tar.zst",
-    "sha256": "bc3849b084548e5cd8b5e3c3e458c17162d77425c43642a7a2e89dc3caae01cc"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.36.8%2Bk3s1/k3s-airgap-images-arm.tar.zst",
+    "sha256": "60a61ca0d4935e12fa4c4ac50890c84718bcbca76d331009a23cbd3a0a477c19"
   },
   "airgap-images-arm64-tar-gz": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.36.7%2Bk3s1/k3s-airgap-images-arm64.tar.gz",
-    "sha256": "f8e8c572310966f7a0ba6cb7d094f5a66774719e46545a8a289ac331773ee402"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.36.8%2Bk3s1/k3s-airgap-images-arm64.tar.gz",
+    "sha256": "be8484066cae160fc5e83c74440e81cb61f236d1dc568513baab434b4e5cb317"
   },
   "airgap-images-arm64-tar-zst": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.36.7%2Bk3s1/k3s-airgap-images-arm64.tar.zst",
-    "sha256": "d81cb3c154ffde6655c19f376cb594efca0393b438fd58f5bd65041d38baab0c"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.36.8%2Bk3s1/k3s-airgap-images-arm64.tar.zst",
+    "sha256": "896066f0ed87c568a1e21276fa561a73a113813ac5715d53ef6076135aba463f"
   }
 }
diff --git a/pkgs/applications/networking/cluster/k3s/1_36/versions.nix b/pkgs/applications/networking/cluster/k3s/1_36/versions.nix
index e2a99b427158..ed819369cecf 100644
--- a/pkgs/applications/networking/cluster/k3s/1_36/versions.nix
+++ b/pkgs/applications/networking/cluster/k3s/1_36/versions.nix
@@ -1,21 +1,21 @@
 {
-  k3sVersion = "1.36.7+k3s1";
-  k3sCommit = "d20a2d79cff642dac3cf3639c768944f95f4d106";
-  k3sRepoSha256 = "04n1gvpadj0vfpxrrq035rzvbjk65xz1bcha9mp4pr58m0xy1jvh";
-  k3sVendorHash = "sha256-xA+q+4LhqQsXjm+408b+FathDDOOR3eLgh/BIkA5mjw=";
+  k3sVersion = "1.36.8+k3s1";
+  k3sCommit = "2c13f9f24824bc4d900a9e7f62348f7634b769f1";
+  k3sRepoSha256 = "0d1agikpy9j6w7vjvjq8h68c97ghyn6c0s3ybb4y6j39b07hplzj";
+  k3sVendorHash = "sha256-uo0PZUe4YLsXAhovjxRniy0fUoUe7BVDonS1EOlxGgQ=";
   chartVersions = import ./chart-versions.nix;
   imagesVersions = builtins.fromJSON (builtins.readFile ./images-versions.json);
-  k3sRootVersion = "0.15.4";
-  k3sRootSha256 = "0hdw1yxxz54j29d20glfzndl6sslrzkmh31ykq8w8cpzpzqh93n2";
+  k3sRootVersion = "0.15.5";
+  k3sRootSha256 = "19l3w08ri2mzpv745pmg5blgry52g9gx5qa48mhm03v2al3w9cfk";
   k3sCNIVersion = "1.9.1-k3s1";
   k3sCNISha256 = "1ggaz0p1c2k94car9d89a05smz3zx32sxn197b1l5kmjcnzdwadh";
-  containerdVersion = "2.3.7-k3s1.36";
-  containerdSha256 = "0y1bcf9wij1ps4n98l0ydpdh4lxrdabmcwwkbis6gvp45v1kaar2";
+  containerdVersion = "2.3.8-k3s1.36";
+  containerdSha256 = "0cgmaycwrg1l6hnf0mk7p6j3kk9g7fdzg0y20aggc0cd9gwzbaz0";
   containerdPackage = "github.com/k3s-io/containerd/v2";
   criCtlVersion = "1.36.0-k3s1";
   flannelVersion = "v0.28.11";
   flannelPluginVersion = "v1.9.0-flannel1";
-  kubeRouterVersion = "v2.11.1-k3s1";
+  kubeRouterVersion = "v2.12.1-k3s1";
   criDockerdVersion = "v0.3.19-k3s5";
-  helmJobVersion = "v0.14.0-build20261106";
+  helmJobVersion = "v0.14.2-build20261207";
 }
