From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linuxPackages.xone: 0.5.8 -> 0.6.0
Date: Thu, 31 Dec 2026 00:35:00 +0000
Message-ID: <609642.patch.2f6168c8689d@nixpkgs.nixlore.dev>
In-Reply-To: <609642@nixpkgs.nixlore.dev>
References: <609642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609642/commits/2f6168c8689d5730d8e6203bfb6a304de97a6367
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9c9d0ffc77718fab07ea97ff010c2531747309b1)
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
