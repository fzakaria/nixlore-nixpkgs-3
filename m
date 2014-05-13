From: "Athan Clark" <athan.clark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Simple typo
Date: Tue, 13 May 2014 16:36:44 +0000
Message-ID: <2635.patch.5fc3df831c41@nixpkgs.nixlore.dev>
In-Reply-To: <2635@nixpkgs.nixlore.dev>
References: <2635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2635/commits/5fc3df831c41a1ad3cd2a0215c38d9f0a5b3b682
X-GitHub-Login: athanclark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/video/nvidia.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index 0ca5558ee104..2b9221ec5d72 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -18,7 +18,7 @@ let
       config.boot.kernelPackages.nvidia_x11
     else if elem "nvidiaLegacy173" drivers then
       config.boot.kernelPackages.nvidia_x11_legacy173
-    else if elem "nvidiaLegacy304" videoDrivers then
+    else if elem "nvidiaLegacy304" drivers then
       config.boot.kernelPackages.nvidia_x11_legacy304
     else throw "impossible";
 
