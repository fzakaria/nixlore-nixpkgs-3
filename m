From: "Daniel Fajardo" <danielfajardo@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] tygo: add danninx as maintainer
Date: Thu, 24 Dec 2026 03:14:10 +0000
Message-ID: <606760.patch.07df0b7ad94f@nixpkgs.nixlore.dev>
In-Reply-To: <606760@nixpkgs.nixlore.dev>
References: <606760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606760/commits/07df0b7ad94fa07f177e1fa2cea77fc17470b0f6
X-GitHub-Login: danninx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/tygo/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ty/tygo/package.nix b/pkgs/by-name/ty/tygo/package.nix
index e25a2ef696fa..bc27f57d5d8e 100644
--- a/pkgs/by-name/ty/tygo/package.nix
+++ b/pkgs/by-name/ty/tygo/package.nix
@@ -29,7 +29,10 @@ buildGoModule (finalAttrs: {
     description = "Generate Typescript types from Golang source code";
     homepage = "https://github.com/gzuidhof/tygo";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ alexymantha ];
+    maintainers = with lib.maintainers; [
+      alexymantha
+      danninx
+    ];
     mainProgram = "tygo";
   };
 })
