From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] tangerine: fix version date
Date: Thu, 21 May 2026 14:28:31 +0000
Message-ID: <522675.patch.ac5f568ae537@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/ac5f568ae53764d867e95f7f5e85c4347857374c
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Aeva/tangerine/commit/a628e95d181d396246214df5194ac6b18698d811 was made at 2024-01-29
---
 pkgs/by-name/ta/tangerine/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/tangerine/package.nix b/pkgs/by-name/ta/tangerine/package.nix
index 97be2f3d3650..4a2969cf7b33 100644
--- a/pkgs/by-name/ta/tangerine/package.nix
+++ b/pkgs/by-name/ta/tangerine/package.nix
@@ -12,7 +12,7 @@
 
 stdenv.mkDerivation {
   pname = "tangerine";
-  version = "0-unstable-2024-04-05";
+  version = "0-unstable-2024-01-29";
 
   src = fetchFromGitHub {
     owner = "Aeva";
