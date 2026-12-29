From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gopass-hibp: 1.18.0 -> 1.18.2
Date: Tue, 29 Dec 2026 21:05:44 +0000
Message-ID: <609118.patch.ce5ecbe3beeb@nixpkgs.nixlore.dev>
In-Reply-To: <609118@nixpkgs.nixlore.dev>
References: <609118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609118/commits/ce5ecbe3beebf109a0811a81e876b69f6b0ba383
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gopass-hibp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gopass-hibp/package.nix b/pkgs/by-name/go/gopass-hibp/package.nix
index 1ea87a880b49..0c9a799fc112 100644
--- a/pkgs/by-name/go/gopass-hibp/package.nix
+++ b/pkgs/by-name/go/gopass-hibp/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gopass-hibp";
-  version = "1.18.0";
+  version = "1.18.2";
 
   src = fetchFromGitHub {
     owner = "gopasspw";
     repo = "gopass-hibp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dTXDIlbbRfU1t1tiT40pFwVIZy+hZt1v2/3Eus2X6wc=";
+    hash = "sha256-7BJXpP4izXqotoXSyLDYv/lw6p30WGx3TKmj5rwoLZ4=";
   };
 
-  vendorHash = "sha256-KMMIW12jKFgEN+oDZ2sDblY+oOTsrLJsu2JhQE7m60Y=";
+  vendorHash = "sha256-4E2hE8Ucp82h+2ww67w4SAWXYl356y/xEsfAJ59pcL8=";
 
   subPackages = [ "." ];
 
