From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linuxPackages.xone: 0.5.8 -> 0.6.0
Date: Wed, 23 Dec 2026 20:09:59 +0000
Message-ID: <606604.patch.9c9d0ffc7771@nixpkgs.nixlore.dev>
In-Reply-To: <606604@nixpkgs.nixlore.dev>
References: <606604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606604/commits/9c9d0ffc77718fab07ea97ff010c2531747309b1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223200959.qu6MjwukwmsKOnVY6WMQrpihTWRfcM1dZcnwi3rLMvg@z>

---
 pkgs/os-specific/linux/xone/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/xone/default.nix b/pkgs/os-specific/linux/xone/default.nix
index c738a1cf13a9..e56a1b86d8f7 100644
--- a/pkgs/os-specific/linux/xone/default.nix
+++ b/pkgs/os-specific/linux/xone/default.nix
@@ -7,13 +7,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xone";
-  version = "0.5.8";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "dlundqvist";
     repo = "xone";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ENk/SOUzXbzXYhwN3AdbO2u/tWjf/Mn+V22A2ce21XU=";
+    hash = "sha256-arvxHaUL+yWB49eBUOlB4JUhpAFCTSdx5QsLqLl7VkY=";
   };
 
   setSourceRoot = ''
