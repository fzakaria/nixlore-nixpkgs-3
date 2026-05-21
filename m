From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] sharedown: fix version date
Date: Thu, 21 May 2026 14:28:29 +0000
Message-ID: <522675.patch.bf7be430ad08@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/bf7be430ad084cd15a2f2c13a9c2e351682b58d5
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/kylon/Sharedown/commit/5d0cbe2d25de6e288e35bd549f436b090d6e287a was made at 2026-02-22
---
 pkgs/by-name/sh/sharedown/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sh/sharedown/package.nix b/pkgs/by-name/sh/sharedown/package.nix
index fedaa6db4cef..e381f3d061d9 100644
--- a/pkgs/by-name/sh/sharedown/package.nix
+++ b/pkgs/by-name/sh/sharedown/package.nix
@@ -21,7 +21,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "Sharedown";
-  version = "5.3.6-unstable-2025-12-16";
+  version = "5.3.6-unstable-2026-02-22";
 
   src = fetchFromGitHub {
     owner = "kylon";
