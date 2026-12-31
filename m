From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cliproxyapi: 8.1.37 -> 8.1.43
Date: Thu, 31 Dec 2026 18:34:58 +0000
Message-ID: <609917.patch.fef40061aa6a@nixpkgs.nixlore.dev>
In-Reply-To: <609917@nixpkgs.nixlore.dev>
References: <609917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609917/commits/fef40061aa6adc0d2cefb40aefae3e194af664e3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0c293e787e1f8d328fd1b1c7c43c2f24ec8877d1)
---
 pkgs/by-name/cl/cliproxyapi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/cliproxyapi/package.nix b/pkgs/by-name/cl/cliproxyapi/package.nix
index 0758f45cc64f..15416ef85bd4 100644
--- a/pkgs/by-name/cl/cliproxyapi/package.nix
+++ b/pkgs/by-name/cl/cliproxyapi/package.nix
@@ -11,13 +11,13 @@ buildGoModule (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "cliproxyapi";
-  version = "8.1.37";
+  version = "8.1.43";
 
   src = fetchFromGitHub {
     owner = "router-for-me";
     repo = "CLIProxyAPI";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-n90NfraLyOCEDotLa46YsgDRjtdFd9+BRGrRn1OQk2g=";
+    hash = "sha256-3bXE1+gnu9fP8kWtKQyoTbOL+r8E8ylytoF/eMAq0F4=";
   };
 
   vendorHash = "sha256-0Z+YLc70yYGHhsEqqLoHCsZe5n9lIFLiRQ+yzejqDfg=";
