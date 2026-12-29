From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gopass-summon-provider: 1.18.0 -> 1.18.2
Date: Tue, 29 Dec 2026 21:05:37 +0000
Message-ID: <609117.patch.68326910c9ac@nixpkgs.nixlore.dev>
In-Reply-To: <609117@nixpkgs.nixlore.dev>
References: <609117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609117/commits/68326910c9ac592529fc4eaff2d4c73c9d076dc9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gopass-summon-provider/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gopass-summon-provider/package.nix b/pkgs/by-name/go/gopass-summon-provider/package.nix
index 27bc6a1d7690..6dc42102bc38 100644
--- a/pkgs/by-name/go/gopass-summon-provider/package.nix
+++ b/pkgs/by-name/go/gopass-summon-provider/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gopass-summon-provider";
-  version = "1.18.0";
+  version = "1.18.2";
 
   src = fetchFromGitHub {
     owner = "gopasspw";
     repo = "gopass-summon-provider";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GDdBYcUhQ/vsAff8VNdC1xkmgCa+irVEkgu7zF0ZJm4=";
+    hash = "sha256-WIOott5bBCWZxY2LuB3TV98fenaHZLE4oIt0AMvHqqI=";
   };
 
-  vendorHash = "sha256-KMMIW12jKFgEN+oDZ2sDblY+oOTsrLJsu2JhQE7m60Y=";
+  vendorHash = "sha256-4E2hE8Ucp82h+2ww67w4SAWXYl356y/xEsfAJ59pcL8=";
 
   subPackages = [ "." ];
 
