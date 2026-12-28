From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lsoff: 0.1.6 -> 0.1.8
Date: Mon, 28 Dec 2026 20:03:53 +0000
Message-ID: <608639.patch.411ca9adf8cb@nixpkgs.nixlore.dev>
In-Reply-To: <608639@nixpkgs.nixlore.dev>
References: <608639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608639/commits/411ca9adf8cb2639f618f16c7e87715b124fa577
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ls/lsoff/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ls/lsoff/package.nix b/pkgs/by-name/ls/lsoff/package.nix
index e6ac18b1d525..3ffb59e885e2 100644
--- a/pkgs/by-name/ls/lsoff/package.nix
+++ b/pkgs/by-name/ls/lsoff/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "lsoff";
-  version = "0.1.6";
+  version = "0.1.8";
   __structuredAttrs = true;
   __darwinAllowLocalNetworking = true;
 
@@ -16,7 +16,7 @@ buildGoModule (finalAttrs: {
     owner = "yutat23";
     repo = "lsoff";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yR3/5wLApZdw8/0JSf49630mMRrLA8AF5YXojxACTaY=";
+    hash = "sha256-3g1PesxKyN5IcNEC65HFkQdFyr0xaWFFfHp5alSIjYs=";
   };
 
   vendorHash = "sha256-IQJQwWWL7fRbfA+u92yv7oV5LYuhu8BW4DGTlHHwXs4=";
