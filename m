From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] regal: 0.43.0 -> 0.45.0
Date: Thu, 17 Dec 2026 20:47:55 +0000
Message-ID: <603920.patch.db2a630cef4b@nixpkgs.nixlore.dev>
In-Reply-To: <603920@nixpkgs.nixlore.dev>
References: <603920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603920/commits/db2a630cef4b45c67b934a46e4d0af031f8986d7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/regal/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/regal/package.nix b/pkgs/by-name/re/regal/package.nix
index 43346bd0a6ce..fe18484c9278 100644
--- a/pkgs/by-name/re/regal/package.nix
+++ b/pkgs/by-name/re/regal/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "regal";
-  version = "0.43.0";
+  version = "0.45.0";
 
   src = fetchFromGitHub {
     owner = "open-policy-agent";
     repo = "regal";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-m2KA+TZqFN0h+eUj5Pj36aGjiJegxbeKlAvudt2giiE=";
+    hash = "sha256-4NeyfhWj55U2t5f8ClkPgpjIfuAjSG1F379aOjyfL0s=";
   };
 
-  vendorHash = "sha256-SvJVf6Q7d8Or7iBL2yU1uZ5nY4HNV1fH8x0R0sN/g0o=";
+  vendorHash = "sha256-+xLreFdaIt5VjZdMc9bfruYNak6cw1gPtsEgLIhtA4Q=";
 
   # Only build the main binary, exclude build/lsp/main.go
   subPackages = [ "." ];
