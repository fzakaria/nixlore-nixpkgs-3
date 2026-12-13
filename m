From: "Maevi" <me@maevi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] k3s_1_35: 1.35.10+k3s1 -> 1.35.11+k3s1
Date: Sun, 13 Dec 2026 16:37:04 +0000
Message-ID: <601924.patch.c4dc0772ffa1@nixpkgs.nixlore.dev>
In-Reply-To: <601924@nixpkgs.nixlore.dev>
References: <601924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601924/commits/c4dc0772ffa1eb742fe2a05734e34c91c049a300
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/k3s-io/k3s/releases/tag/v1.35.11%2Bk3s1

(cherry picked from commit d0daf15f3addd32dbc0fa518986c96ab9d2d1765)
---
 .../cluster/k3s/1_35/chart-versions.nix       |  8 +++----
 .../cluster/k3s/1_35/images-versions.json     | 24 +++++++++----------
 .../networking/cluster/k3s/1_35/versions.nix  | 16 ++++++-------
 3 files changed, 24 insertions(+), 24 deletions(-)

diff --git a/pkgs/applications/networking/cluster/k3s/1_35/chart-versions.nix b/pkgs/applications/networking/cluster/k3s/1_35/chart-versions.nix
index 9e8a7186e97d..361476f85271 100644
--- a/pkgs/applications/networking/cluster/k3s/1_35/chart-versions.nix
+++ b/pkgs/applications/networking/cluster/k3s/1_35/chart-versions.nix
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
diff --git a/pkgs/applications/networking/cluster/k3s/1_35/images-versions.json b/pkgs/applications/networking/cluster/k3s/1_35/images-versions.json
index f1835831069e..7546eb1ac601 100644
--- a/pkgs/applications/networking/cluster/k3s/1_35/images-versions.json
+++ b/pkgs/applications/networking/cluster/k3s/1_35/images-versions.json
@@ -1,26 +1,26 @@
 {
   "airgap-images-amd64-tar-gz": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.35.10%2Bk3s1/k3s-airgap-images-amd64.tar.gz",
-    "sha256": "0acc2140b72a00d72d160a5551d506f54d5cc57a6153aa66e2da2f426cbd12ca"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.35.11%2Bk3s1/k3s-airgap-images-amd64.tar.gz",
+    "sha256": "edaeb94785dfa88a6acf9dc844e57dea8b32ed2c0cda9348f39f4007b43f3312"
   },
   "airgap-images-amd64-tar-zst": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.35.10%2Bk3s1/k3s-airgap-images-amd64.tar.zst",
-    "sha256": "c10a9f07c357cfc41488f29c15872621ac8664c9864b3d1148a10155c9a1c2ff"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.35.11%2Bk3s1/k3s-airgap-images-amd64.tar.zst",
+    "sha256": "a6b64d13f6fefd1d8580bf8e287771d46c96136031190982d13ba44aada0634d"
   },
   "airgap-images-arm-tar-gz": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.35.10%2Bk3s1/k3s-airgap-images-arm.tar.gz",
-    "sha256": "46c4b26405f2e58793a168494637715e3aedd861e5799370b3087298dc6742fa"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.35.11%2Bk3s1/k3s-airgap-images-arm.tar.gz",
+    "sha256": "b965341d0f7e2756049ce7d21d7f79fb41507514dd10995cee3bdd5757182592"
   },
   "airgap-images-arm-tar-zst": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.35.10%2Bk3s1/k3s-airgap-images-arm.tar.zst",
-    "sha256": "7d55a87cf0c7e0242ecd0d0566d94c8aaac49c567ded9f9221073c063a68bc79"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.35.11%2Bk3s1/k3s-airgap-images-arm.tar.zst",
+    "sha256": "11eb1c8169089ca9a15a7f2eca5a94a5d465e1b34807eb7bd8512d0b5cfe53c3"
   },
   "airgap-images-arm64-tar-gz": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.35.10%2Bk3s1/k3s-airgap-images-arm64.tar.gz",
-    "sha256": "38499a17bcbfce051fd2950a91a343951e4841bd4472745ce0fedd4fef3e83c0"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.35.11%2Bk3s1/k3s-airgap-images-arm64.tar.gz",
+    "sha256": "fc582a51b9bf27c425d9d9f619b2782369ddefb7cc668812d5ffe826280c6bbb"
   },
   "airgap-images-arm64-tar-zst": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.35.10%2Bk3s1/k3s-airgap-images-arm64.tar.zst",
-    "sha256": "60236f6ff33231eab0572af562d70d2e55a815f9bdb5a13a827d7f7840d6ea54"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.35.11%2Bk3s1/k3s-airgap-images-arm64.tar.zst",
+    "sha256": "c0ddd11f4fca0dfa9962597f5501abb6569c1ebb4bc779fb8abf3e109b4e4dac"
   }
 }
diff --git a/pkgs/applications/networking/cluster/k3s/1_35/versions.nix b/pkgs/applications/networking/cluster/k3s/1_35/versions.nix
index 003269808648..3d1e56b751a6 100644
--- a/pkgs/applications/networking/cluster/k3s/1_35/versions.nix
+++ b/pkgs/applications/networking/cluster/k3s/1_35/versions.nix
@@ -1,21 +1,21 @@
 {
-  k3sVersion = "1.35.10+k3s1";
-  k3sCommit = "6d11235c21acae16300c4aaf996155ac7388277e";
-  k3sRepoSha256 = "18hvjfmw77wa49asr5shzibyfklizmmbj0wdspfs6drr1j1raai0";
-  k3sVendorHash = "sha256-5T/6s2zVL1zFfmSL66YQeKG4aCsR/Kd5M2HFVWCFex0=";
+  k3sVersion = "1.35.11+k3s1";
+  k3sCommit = "131e6d9a0cfebfa9824f44878737e02890b9f5de";
+  k3sRepoSha256 = "0m837l4px6bvw6i0h82bza7dywhkxb57vfwm4gacm6dm6qwq6vm9";
+  k3sVendorHash = "sha256-S43FYcy5Oy1BjmJdxYqVoXgdxi9sw1y5db5WnHnMAo4=";
   chartVersions = import ./chart-versions.nix;
   imagesVersions = builtins.fromJSON (builtins.readFile ./images-versions.json);
-  k3sRootVersion = "0.15.3";
-  k3sRootSha256 = "0w1di4wgcqfnphriq9ln9552z8gmlz5f5lzxipgxqwdzqhqb4fcr";
+  k3sRootVersion = "0.15.4";
+  k3sRootSha256 = "0hdw1yxxz54j29d20glfzndl6sslrzkmh31ykq8w8cpzpzqh93n2";
   k3sCNIVersion = "1.9.1-k3s1";
   k3sCNISha256 = "1ggaz0p1c2k94car9d89a05smz3zx32sxn197b1l5kmjcnzdwadh";
   containerdVersion = "2.2.10-k3s1";
   containerdSha256 = "03dilymayij81zl6il9hibhyfm56xlx0sxdqjy1r1lanyi6p85yc";
   containerdPackage = "github.com/k3s-io/containerd/v2";
   criCtlVersion = "1.35.0-k3s2";
-  flannelVersion = "v0.28.10";
+  flannelVersion = "v0.28.11";
   flannelPluginVersion = "v1.9.0-flannel1";
   kubeRouterVersion = "v2.11.1-k3s2";
   criDockerdVersion = "v0.3.19-k3s3";
-  helmJobVersion = "v0.13.3-build20261021";
+  helmJobVersion = "v0.14.0-build20261106";
 }
