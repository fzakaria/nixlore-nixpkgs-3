From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.nvidiaPackages.vulkan_beta: 621.73.04 -> 621.73.07
Date: Fri, 18 Dec 2026 23:42:42 +0000
Message-ID: <604451.patch.89c278a85905@nixpkgs.nixlore.dev>
In-Reply-To: <604451@nixpkgs.nixlore.dev>
References: <604451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604451/commits/89c278a85905c621b13bae9a2ab87e090838f2b8
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nvidia-x11/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
index 5785de3c593d..76e96b108c8b 100644
--- a/pkgs/os-specific/linux/nvidia-x11/default.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/default.nix
@@ -68,12 +68,12 @@ rec {
   # Vulkan developer beta driver
   # See here for more information: https://developer.nvidia.com/vulkan-driver
   vulkan_beta = generic rec {
-    version = "621.73.04";
+    version = "621.73.07";
     persistencedVersion = "620.85.02";
     settingsVersion = "620.85.02";
-    sha256_64bit = "sha256-yfRVd5Oqh25vrM1PkwgeLA9IXLCBrDcIeC4lZx6ODk0=";
-    sha256_aarch64 = "sha256-KGlr79FmA2XN/9qhL8oqA9P23CujoyFRDeVfqLTQlHE=";
-    openSha256 = "sha256-sUZ09o6WxoZEsotp1Zda+pzkpFD1TdfcQ9j+jUQCJmU=";
+    sha256_64bit = "sha256-1RiQRR6VT0p86YdRQ1eIPeMWhPd/2TYB+z+0NhcRIbA=";
+    sha256_aarch64 = "sha256-rV0t6AfxTx2ABZAPHT72NFM1QctmQqSfl8iiVOeSBh8=";
+    openSha256 = "sha256-azNI8AlryXaw+LJpjvh4E7lX6651MqjYDEvM6cnBeqI=";
     settingsSha256 = "sha256-FNI2CPrH4Bwde4lHH4jiR8veuZLkz9mzJqnYfRRkMws=";
     persistencedSha256 = "sha256-VpnStvOPKS7teaUY3enObBuDSaS4F1p71ZyXBV8T8as=";
     url = "https://developer.nvidia.com/downloads/assets/gameworks/downloads/secure/Vulkan_Beta_Drivers/NVIDIA-Linux-${stdenv.hostPlatform.parsed.cpu.name}-${version}.run";
