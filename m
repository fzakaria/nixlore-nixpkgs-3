From: "Daniel Fajardo" <danielfajardo@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] tygo: add danninx as maintainer
Date: Thu, 24 Dec 2026 03:14:10 +0000
Message-ID: <606760.patch.08ebe45ed169@nixpkgs.nixlore.dev>
In-Reply-To: <606760@nixpkgs.nixlore.dev>
References: <606760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606760/commits/08ebe45ed169e604b0c97493cc2a78cff86b2e61
X-GitHub-Login: danninx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/tygo/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ty/tygo/package.nix b/pkgs/by-name/ty/tygo/package.nix
index e25a2ef696fa..7475e975deda 100644
--- a/pkgs/by-name/ty/tygo/package.nix
+++ b/pkgs/by-name/ty/tygo/package.nix
@@ -29,7 +29,7 @@ buildGoModule (finalAttrs: {
     description = "Generate Typescript types from Golang source code";
     homepage = "https://github.com/gzuidhof/tygo";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ alexymantha ];
+    maintainers = with lib.maintainers; [ alexymantha danninx ];
     mainProgram = "tygo";
   };
 })
