From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitea-mcp-server: 1.13.0 -> 1.15.0
Date: Tue, 29 Dec 2026 06:27:51 +0000
Message-ID: <608825.patch.bc34f1005e6d@nixpkgs.nixlore.dev>
In-Reply-To: <608825@nixpkgs.nixlore.dev>
References: <608825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608825/commits/bc34f1005e6d5452adbbf17cb22d91b3a612b1ff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitea-mcp-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitea-mcp-server/package.nix b/pkgs/by-name/gi/gitea-mcp-server/package.nix
index 4c8b0ab5ca06..091770d5664d 100644
--- a/pkgs/by-name/gi/gitea-mcp-server/package.nix
+++ b/pkgs/by-name/gi/gitea-mcp-server/package.nix
@@ -6,17 +6,17 @@
 
 buildGo127Module (finalAttrs: {
   pname = "gitea-mcp-server";
-  version = "1.13.0";
+  version = "1.15.0";
 
   src = fetchFromGitea {
     domain = "gitea.com";
     owner = "gitea";
     repo = "gitea-mcp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-379IggMIyKSmyFRzrrILj2wk8ZPYn5w3jxFkyIPfmIA=";
+    hash = "sha256-mUOESF5jabXJARtYbYyXIdK5ZInE/XOvCWYHcu/+HnM=";
   };
 
-  vendorHash = "sha256-IRzkeTlbLvnyVpAB1Qte4mE6/3hRKj5nkZRQN1JJGeI=";
+  vendorHash = "sha256-1gtFjQdWTQyWXz67XKfSe8E7HfD38GrFI788TXHncv8=";
 
   subPackages = [ "." ];
 
