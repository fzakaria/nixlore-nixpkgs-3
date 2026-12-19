From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cliproxyapi: 8.1.23 -> 8.1.31
Date: Sat, 19 Dec 2026 08:52:24 +0000
Message-ID: <604574.patch.77713f6f157d@nixpkgs.nixlore.dev>
In-Reply-To: <604574@nixpkgs.nixlore.dev>
References: <604574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604574/commits/77713f6f157d6fe91cf8f52ca6830368a718ac01
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 91062fd72716a4651dae7607ab8d50f5beedd945)
---
 pkgs/by-name/cl/cliproxyapi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/cliproxyapi/package.nix b/pkgs/by-name/cl/cliproxyapi/package.nix
index 95efefb111f6..c6192977f655 100644
--- a/pkgs/by-name/cl/cliproxyapi/package.nix
+++ b/pkgs/by-name/cl/cliproxyapi/package.nix
@@ -11,16 +11,16 @@ buildGoModule (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "cliproxyapi";
-  version = "8.1.23";
+  version = "8.1.31";
 
   src = fetchFromGitHub {
     owner = "router-for-me";
     repo = "CLIProxyAPI";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MqB8aR2GRjB3o5FFb/g2XFBRc5JAFgFn5vSGrp9LMHY=";
+    hash = "sha256-EHuL/g21TV6mA7b0eg1PaEAasC4A1mAW2P8hlmHYWGM=";
   };
 
-  vendorHash = "sha256-WUbMD30d1CU1KWFey8dIG0K/lO4TCObiuDJowITRwk8=";
+  vendorHash = "sha256-0Z+YLc70yYGHhsEqqLoHCsZe5n9lIFLiRQ+yzejqDfg=";
 
   subPackages = [ "cmd/server" ];
 
