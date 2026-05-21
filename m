From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] cdecl-blocks: fix version date
Date: Thu, 21 May 2026 14:28:03 +0000
Message-ID: <522675.patch.8b27ab03988c@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/8b27ab03988cf2e74e6c1658561834e0df2f63ae
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ridiculousfish/cdecl-blocks/commit/0fdb58f78bdc96409b07fa2945673e2d80c74557 was made at 2025-08-31
---
 pkgs/by-name/cd/cdecl-blocks/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cd/cdecl-blocks/package.nix b/pkgs/by-name/cd/cdecl-blocks/package.nix
index 0d67da43f397..cc84a1c1284f 100644
--- a/pkgs/by-name/cd/cdecl-blocks/package.nix
+++ b/pkgs/by-name/cd/cdecl-blocks/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation {
   pname = "cdecl-blocks";
-  version = "2.5-unstable-2024-05-07";
+  version = "2.5-unstable-2025-08-31";
 
   src = fetchFromGitHub {
     owner = "ridiculousfish";
