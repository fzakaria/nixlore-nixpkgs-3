From: "Aycan iRiCAN" <iricanaycan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Removed binary argument from networkTransport and networkTransportTcp
Date: Sat, 21 Jun 2014 13:39:31 +0000
Message-ID: <3035.patch.719d0b64e03a@nixpkgs.nixlore.dev>
In-Reply-To: <3035@nixpkgs.nixlore.dev>
References: <3035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3035/commits/719d0b64e03a46eabc0cc460baa2d8faaf7d3584
X-GitHub-Login: aycanirican
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haskell-defaults.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/haskell-defaults.nix b/pkgs/top-level/haskell-defaults.nix
index 652a826e95a9..7cbe57c49c79 100644
--- a/pkgs/top-level/haskell-defaults.nix
+++ b/pkgs/top-level/haskell-defaults.nix
@@ -45,8 +45,6 @@
     modularArithmetic = null;           # requires base >= 4.7
     pipesBinary = super.pipesBinary.override { binary = self.binary_0_7_2_1; };
     rank1dynamic = super.rank1dynamic.override { binary = self.binary_0_7_2_1; };
-    networkTransport = super.networkTransport.override { binary = self.binary_0_7_2_1; };
-    networkTransportTcp = super.networkTransportTcp.override { binary = self.binary_0_7_2_1; };
     distributedStatic = super.distributedStatic.override { binary = self.binary_0_7_2_1; };
     distributedProcess = super.distributedProcess.override { binary = self.binary_0_7_2_1; };
     singletons = null;                  # requires base >= 4.7
