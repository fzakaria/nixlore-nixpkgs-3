From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] hedgedoc-cli: fix version date
Date: Thu, 21 May 2026 14:27:55 +0000
Message-ID: <522675.patch.ec8d9500dfc7@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/ec8d9500dfc7191a5d699f56d7d1d4c160d266e9
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/hedgedoc/cli/commit/defeac80ca97fedcb19bdcddc516fd8f6e55fe8c was made at 2022-06-05
---
 pkgs/by-name/he/hedgedoc-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/he/hedgedoc-cli/package.nix b/pkgs/by-name/he/hedgedoc-cli/package.nix
index f6456679113a..49cfc3a340ad 100644
--- a/pkgs/by-name/he/hedgedoc-cli/package.nix
+++ b/pkgs/by-name/he/hedgedoc-cli/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hedgedoc-cli";
-  version = "1.0-unstable-2025-05-01";
+  version = "1.0-unstable-2022-06-05";
 
   src = fetchFromGitHub {
     owner = "hedgedoc";
