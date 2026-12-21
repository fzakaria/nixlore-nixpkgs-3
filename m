From: "Brayd" <info@braydmedia.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Update pkgs/by-name/en/ente-desktop/package.nix
Date: Mon, 21 Dec 2026 21:22:07 +0000
Message-ID: <605720.patch.7b4789fc934d@nixpkgs.nixlore.dev>
In-Reply-To: <605720@nixpkgs.nixlore.dev>
References: <605720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605720/commits/7b4789fc934d39f9badae26554900824c1159536
X-GitHub-Login: br4yd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221212207.eSVK8cYQ7rujxq-I1vBWKxjKwQu9xypqWE91B4OyCtk@z>

Co-authored-by: wrenchd <hello@wrenchd.dev>
---
 pkgs/by-name/en/ente-desktop/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/en/ente-desktop/package.nix b/pkgs/by-name/en/ente-desktop/package.nix
index ea27cfc2aabb..ee3627ca1730 100644
--- a/pkgs/by-name/en/ente-desktop/package.nix
+++ b/pkgs/by-name/en/ente-desktop/package.nix
@@ -256,7 +256,6 @@ buildNpmPackage (finalAttrs: {
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
-      "x86_64-darwin"
       "aarch64-darwin"
     ];
   };
