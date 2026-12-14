From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gomtree: 0.7.0 -> 0.8.0
Date: Mon, 14 Dec 2026 07:58:36 +0000
Message-ID: <602231.patch.98287898fd90@nixpkgs.nixlore.dev>
In-Reply-To: <602231@nixpkgs.nixlore.dev>
References: <602231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602231/commits/98287898fd90d46e1c724bb946316795c24cc987
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gomtree/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/gomtree/package.nix b/pkgs/by-name/go/gomtree/package.nix
index 01baf31d5c9f..bbb516d4ad09 100644
--- a/pkgs/by-name/go/gomtree/package.nix
+++ b/pkgs/by-name/go/gomtree/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "gomtree";
-  version = "0.7.0";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "vbatts";
     repo = "go-mtree";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-MLZybHyYxRxxRy0/pd1n8apcfzrNVu2joP2S2P4KRHU=";
+    hash = "sha256-oYyxpPSeafhhiDgFaEx933cnh4NccZCiVJ8+NnA+EhE=";
   };
 
   vendorHash = null;
