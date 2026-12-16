From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ttop: 1.6.2 -> 1.8.1
Date: Wed, 16 Dec 2026 00:55:37 +0000
Message-ID: <603015.patch.3de15e6660de@nixpkgs.nixlore.dev>
In-Reply-To: <603015@nixpkgs.nixlore.dev>
References: <603015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603015/commits/3de15e6660dee7927209078d781054ab135a43ea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/ttop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tt/ttop/package.nix b/pkgs/by-name/tt/ttop/package.nix
index 3d4a5d19cc44..85bd0fa49af6 100644
--- a/pkgs/by-name/tt/ttop/package.nix
+++ b/pkgs/by-name/tt/ttop/package.nix
@@ -7,13 +7,13 @@
 
 buildNimPackage (finalAttrs: {
   pname = "ttop";
-  version = "1.6.2";
+  version = "1.8.1";
 
   src = fetchFromGitHub {
     owner = "inv2004";
     repo = "ttop";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-+QQ5eLqEWZFCOyPKtYLWFZwt+8D2c87GvE3GyDpkiyE=";
+    hash = "sha256-xl7VQQ2h/qqVLaPhV0aBrhA1tHY9p4UiR7pLsWMchKw=";
   };
 
   lockFile = ./lock.json;
