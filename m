From: "Aycan iRiCAN" <iricanaycan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Add binary to networkTransport again.
Date: Sat, 21 Jun 2014 13:39:32 +0000
Message-ID: <3035.patch.8fe08c34a4bf@nixpkgs.nixlore.dev>
In-Reply-To: <3035@nixpkgs.nixlore.dev>
References: <3035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3035/commits/8fe08c34a4bfb440e4288ec8728ae0910e78e88d
X-GitHub-Login: aycanirican
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haskell-defaults.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/haskell-defaults.nix b/pkgs/top-level/haskell-defaults.nix
index 7cbe57c49c79..a770cbdda8f7 100644
--- a/pkgs/top-level/haskell-defaults.nix
+++ b/pkgs/top-level/haskell-defaults.nix
@@ -46,6 +46,7 @@
     pipesBinary = super.pipesBinary.override { binary = self.binary_0_7_2_1; };
     rank1dynamic = super.rank1dynamic.override { binary = self.binary_0_7_2_1; };
     distributedStatic = super.distributedStatic.override { binary = self.binary_0_7_2_1; };
+    networkTransport = super.networkTransport.override { binary = self.binary_0_7_2_1; };
     distributedProcess = super.distributedProcess.override { binary = self.binary_0_7_2_1; };
     singletons = null;                  # requires base >= 4.7
     vty_5_1_0 = super.vty_5_1_0.override { cabal = self.cabal.override { Cabal = self.Cabal_1_18_1_3; }; };
