From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] viewnior: fix version date
Date: Thu, 21 May 2026 14:28:10 +0000
Message-ID: <522675.patch.f43ed3680b09@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/f43ed3680b092f0f684bfb1a39a470f442b2299d
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Artturin/Viewnior/commit/23ce6e5630b24509d8009f17a833ad9e59b85fab was made at 2024-10-19
---
 pkgs/by-name/vi/viewnior/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/vi/viewnior/package.nix b/pkgs/by-name/vi/viewnior/package.nix
index ab06f10d4cfb..0b3cf53a6f49 100644
--- a/pkgs/by-name/vi/viewnior/package.nix
+++ b/pkgs/by-name/vi/viewnior/package.nix
@@ -24,7 +24,7 @@
 
 stdenv.mkDerivation {
   pname = "viewnior-gtk3";
-  version = "1.8-unstable-2023-11-23";
+  version = "1.8-unstable-2024-10-19";
 
   src = fetchFromGitHub {
     #owner = "hellosiyan";
