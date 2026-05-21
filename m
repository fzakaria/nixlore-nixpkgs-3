From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] bin2c: fix version date
Date: Thu, 21 May 2026 14:28:28 +0000
Message-ID: <522675.patch.d7d2f5df9d8f@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/d7d2f5df9d8f47a7e05e23ad667ecbd7a69df30b
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/adobe/bin2c/commit/4300880a350679a808dc05bdc2840368f5c24d9a was made at 2020-08-07
---
 pkgs/by-name/bi/bin2c/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bi/bin2c/package.nix b/pkgs/by-name/bi/bin2c/package.nix
index 7101b17f2000..1cab286cc1a2 100644
--- a/pkgs/by-name/bi/bin2c/package.nix
+++ b/pkgs/by-name/bi/bin2c/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation {
   pname = "bin2c";
-  version = "0-unstable-2020-05-30";
+  version = "0-unstable-2020-08-07";
 
   src = fetchFromGitHub {
     owner = "adobe";
