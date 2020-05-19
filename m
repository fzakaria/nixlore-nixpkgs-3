From: "Poscat" <poscat@mail.poscat.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.vulkan: unbreak
Date: Tue, 19 May 2020 04:58:47 +0000
Message-ID: <88130.patch.27e5d3fb6e0d@nixpkgs.nixlore.dev>
In-Reply-To: <88130@nixpkgs.nixlore.dev>
References: <88130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88130/commits/27e5d3fb6e0d74c7638ce8a3ed6c77db955f4dea
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index b751a2cd9cab..bf624426c982 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -10491,7 +10491,6 @@ broken-packages:
   - vty-menu
   - vty-ui
   - vty-ui-extras
-  - vulkan
   - VulkanMemoryAllocator
   - waargonaut
   - wacom-daemon
