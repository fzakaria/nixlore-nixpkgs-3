From: "Daniel Fajardo" <danielfajardo@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] diskus: add danninx as maintainer
Date: Thu, 24 Dec 2026 03:14:08 +0000
Message-ID: <606760.patch.854ea6aad230@nixpkgs.nixlore.dev>
In-Reply-To: <606760@nixpkgs.nixlore.dev>
References: <606760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606760/commits/854ea6aad2306c36b8dc0a95bd744af7fc979dd4
X-GitHub-Login: danninx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diskus/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/di/diskus/package.nix b/pkgs/by-name/di/diskus/package.nix
index 0f0d4a712118..f755f1f92484 100644
--- a/pkgs/by-name/di/diskus/package.nix
+++ b/pkgs/by-name/di/diskus/package.nix
@@ -26,7 +26,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
         asl20
         mit
       ];
-    maintainers = [ ];
+    maintainers =  with lib.maintainers; [ danninx ];
     platforms = lib.platforms.unix;
     longDescription = ''
       diskus is a very simple program that computes the total size of the
