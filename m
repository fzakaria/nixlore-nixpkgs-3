From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] railway-wallet: 5.24.21 -> 5.26.1
Date: Mon, 05 Oct 2026 20:29:15 +0000
Message-ID: <570615.patch.02696d66c7f3@nixpkgs.nixlore.dev>
In-Reply-To: <570615@nixpkgs.nixlore.dev>
References: <570615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570615/commits/02696d66c7f3f6f265469b28608a61061340ee93
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/railway-wallet/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/railway-wallet/package.nix b/pkgs/by-name/ra/railway-wallet/package.nix
index 917c63843e1b..9be96bc6d5b5 100644
--- a/pkgs/by-name/ra/railway-wallet/package.nix
+++ b/pkgs/by-name/ra/railway-wallet/package.nix
@@ -5,11 +5,11 @@
 }:
 appimageTools.wrapType2 (finalAttrs: {
   pname = "railway-wallet";
-  version = "5.24.21";
+  version = "5.26.1";
 
   src = fetchurl {
     url = "https://github.com/Railway-Wallet/Railway-Wallet/releases/download/v${finalAttrs.version}/Railway.linux.x86_64.AppImage";
-    hash = "sha256-21Z9ulzYGIjntAHuA3t7Bl5yIqM7y39jALM4tDBa0Qw=";
+    hash = "sha256-M/omRjH2s13oUq2NNih418o5BszVNyFkCW8FNiKq0k4=";
   };
 
   meta = {
