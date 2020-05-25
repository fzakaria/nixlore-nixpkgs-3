From: "Poscat" <poscat@mail.poscat.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/25] haskellPackages.vulkan: unbreak
Date: Mon, 25 May 2020 20:03:46 +0000
Message-ID: <88894.patch.44e8c5c0b896@nixpkgs.nixlore.dev>
In-Reply-To: <88894@nixpkgs.nixlore.dev>
References: <88894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88894/commits/44e8c5c0b8969376c0e968190683d7b650cf6ce4
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index f35e66f28b72..700dfeed4c30 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -10497,7 +10497,6 @@ broken-packages:
   - vty-menu
   - vty-ui
   - vty-ui-extras
-  - vulkan
   - VulkanMemoryAllocator
   - waargonaut
   - wacom-daemon
