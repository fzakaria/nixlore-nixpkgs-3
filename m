From: "rorosen" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] k3s_1_37: 1.37.3+k3s1 -> 1.37.4+k3s1
Date: Sun, 27 Dec 2026 16:21:59 +0000
Message-ID: <608122.patch.0a629a49fc67@nixpkgs.nixlore.dev>
In-Reply-To: <608122@nixpkgs.nixlore.dev>
References: <608122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608122/commits/0a629a49fc674a07c01554c705c237058e854898
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/k3s-io/k3s/releases/tag/v1.37.4%2Bk3s1

(cherry picked from commit 4f242d9de67fb6f56f980b96d7e4bfc85feefde5)
---
 .../cluster/k3s/1_37/images-versions.json     | 24 +++++++++----------
 .../networking/cluster/k3s/1_37/versions.nix  | 20 ++++++++--------
 2 files changed, 22 insertions(+), 22 deletions(-)

diff --git a/pkgs/applications/networking/cluster/k3s/1_37/images-versions.json b/pkgs/applications/networking/cluster/k3s/1_37/images-versions.json
index b646261b916e..73693092a5ce 100644
--- a/pkgs/applications/networking/cluster/k3s/1_37/images-versions.json
+++ b/pkgs/applications/networking/cluster/k3s/1_37/images-versions.json
@@ -1,26 +1,26 @@
 {
   "airgap-images-amd64-tar-gz": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.37.3%2Bk3s1/k3s-airgap-images-amd64.tar.gz",
-    "sha256": "d50d75ee2b4ac844a1cd7d303c64c98d238bc0a970d348ff39f37c9744b67f8e"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.37.4%2Bk3s1/k3s-airgap-images-amd64.tar.gz",
+    "sha256": "33c55a8377e7ce10ffd747804d9bf0d4ac0f530e123cd440f13afc4d94140f18"
   },
   "airgap-images-amd64-tar-zst": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.37.3%2Bk3s1/k3s-airgap-images-amd64.tar.zst",
-    "sha256": "0dc2fb9892e27f19c72ef640310afa20ee418b653a0049b44dce21bafbd8a308"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.37.4%2Bk3s1/k3s-airgap-images-amd64.tar.zst",
+    "sha256": "9bd1081c012605c23abab108706f6b6e6a21901018c7525ae189893dbfe7dc08"
   },
   "airgap-images-arm-tar-gz": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.37.3%2Bk3s1/k3s-airgap-images-arm.tar.gz",
-    "sha256": "38344944a22c1752b1476aadfb130cfe96267aa989621248f3de17ae9da215cb"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.37.4%2Bk3s1/k3s-airgap-images-arm.tar.gz",
+    "sha256": "4ccb2340ed995e224b836bf40476fe5703e0234f496e71514364af374814d05d"
   },
   "airgap-images-arm-tar-zst": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.37.3%2Bk3s1/k3s-airgap-images-arm.tar.zst",
-    "sha256": "83c533caac78027de496558d339121de007db6a7436459a7939908cbce4d9b9a"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.37.4%2Bk3s1/k3s-airgap-images-arm.tar.zst",
+    "sha256": "badec4999fb559b6584026eefdb67f06255a8e20b4d7932f7bb8a38f751740dc"
   },
   "airgap-images-arm64-tar-gz": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.37.3%2Bk3s1/k3s-airgap-images-arm64.tar.gz",
-    "sha256": "313acd756d55832d5e161e6df812eb9c459f56477ebeda64f3549ae2640e860c"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.37.4%2Bk3s1/k3s-airgap-images-arm64.tar.gz",
+    "sha256": "704eedef51870c337510e5c39691617f5569d6650409715df4e0c49c3e7f2999"
   },
   "airgap-images-arm64-tar-zst": {
-    "url": "https://github.com/k3s-io/k3s/releases/download/v1.37.3%2Bk3s1/k3s-airgap-images-arm64.tar.zst",
-    "sha256": "d1f97e2557ce29a9a0260482549068d1e07e5bb9c3061bca8e72b38174087f84"
+    "url": "https://github.com/k3s-io/k3s/releases/download/v1.37.4%2Bk3s1/k3s-airgap-images-arm64.tar.zst",
+    "sha256": "4aa44e292d7f1cc3b55d9f1973dee4112302915a43f65c336ed9ae3ca021120a"
   }
 }
diff --git a/pkgs/applications/networking/cluster/k3s/1_37/versions.nix b/pkgs/applications/networking/cluster/k3s/1_37/versions.nix
index d467e478355c..839e27b7302c 100644
--- a/pkgs/applications/networking/cluster/k3s/1_37/versions.nix
+++ b/pkgs/applications/networking/cluster/k3s/1_37/versions.nix
@@ -1,21 +1,21 @@
 {
-  k3sVersion = "1.37.3+k3s1";
-  k3sCommit = "77c474604bef328a4fd421fd5161c9ab3acedf32";
-  k3sRepoSha256 = "17x4kbkzlpr4g5wlhj6s9vn1dvjvh50w3vqmhxc73awlp1dm996i";
-  k3sVendorHash = "sha256-cRvb55MsKwwT/YYkJ9uMns7kJPgpCitygyOhpEEvuqs=";
+  k3sVersion = "1.37.4+k3s1";
+  k3sCommit = "7543011913203918f19d4049d8cc58ab42d67605";
+  k3sRepoSha256 = "0dp9niaik3frgz0ngf5jaw00zgayidvh2x2akf3v451fr3mqp6js";
+  k3sVendorHash = "sha256-uTDkXS60mv0GL8Y+wa6YPqLrokS40/OJVckQUgdXnSA=";
   chartVersions = import ./chart-versions.nix;
   imagesVersions = builtins.fromJSON (builtins.readFile ./images-versions.json);
-  k3sRootVersion = "0.15.4";
-  k3sRootSha256 = "0hdw1yxxz54j29d20glfzndl6sslrzkmh31ykq8w8cpzpzqh93n2";
+  k3sRootVersion = "0.15.5";
+  k3sRootSha256 = "19l3w08ri2mzpv745pmg5blgry52g9gx5qa48mhm03v2al3w9cfk";
   k3sCNIVersion = "1.9.1-k3s1";
   k3sCNISha256 = "1ggaz0p1c2k94car9d89a05smz3zx32sxn197b1l5kmjcnzdwadh";
-  containerdVersion = "2.3.7-k3s1";
-  containerdSha256 = "01iwvbnxk4bs53gyhk0w5c9gc8wc856jksa0dsm73iskb5fs8dci";
+  containerdVersion = "2.3.8-k3s1";
+  containerdSha256 = "1rfw277d5636djh8272dn8d1i3rvsdwdvl4yfjfyacfgxpk8n88q";
   containerdPackage = "github.com/k3s-io/containerd/v2";
   criCtlVersion = "1.37.0-k3s1";
   flannelVersion = "v0.28.11";
   flannelPluginVersion = "v1.9.0-flannel1";
-  kubeRouterVersion = "v2.11.1-k3s1";
+  kubeRouterVersion = "v2.12.1-k3s1";
   criDockerdVersion = "v0.3.19-k3s5";
-  helmJobVersion = "v0.14.0-build20261106";
+  helmJobVersion = "v0.14.2-build20261207";
 }
