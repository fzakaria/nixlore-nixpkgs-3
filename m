From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] bemoji: fix version date
Date: Thu, 21 May 2026 14:28:16 +0000
Message-ID: <522675.patch.11526d348224@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/11526d3482247d739a08d75dc88416fe2de0e3d2
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/marty-oehme/bemoji/commit/1b5e9c1284ede59d771bfd43780cc8f6f7446f38 was made at 2025-02-06
---
 pkgs/by-name/be/bemoji/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/be/bemoji/package.nix b/pkgs/by-name/be/bemoji/package.nix
index 844f3e139022..46e83a1c6f6d 100644
--- a/pkgs/by-name/be/bemoji/package.nix
+++ b/pkgs/by-name/be/bemoji/package.nix
@@ -5,7 +5,7 @@
 }:
 stdenvNoCC.mkDerivation {
   pname = "bemoji";
-  version = "0.4.0-unstable-2024-04-28";
+  version = "0.4.0-unstable-2025-02-06";
 
   src = fetchFromGitHub {
     owner = "marty-oehme";
