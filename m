From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] wayst: fix version date
Date: Thu, 21 May 2026 14:28:48 +0000
Message-ID: <522675.patch.d88dee746521@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/d88dee746521120ca7eaac543096f42d854f3709
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/91861/wayst/commit/f8b218eec1af706fd5ae287f5073e6422eb8b6d8 was made at 2023-06-06
---
 pkgs/by-name/wa/wayst/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wa/wayst/package.nix b/pkgs/by-name/wa/wayst/package.nix
index 73d75c4b7e36..7c51f0bc83c3 100644
--- a/pkgs/by-name/wa/wayst/package.nix
+++ b/pkgs/by-name/wa/wayst/package.nix
@@ -39,7 +39,7 @@ let
 in
 stdenv.mkDerivation {
   pname = "wayst";
-  version = "0-unstable-2023-07-16";
+  version = "0-unstable-2023-06-06";
 
   src = fetchFromGitHub {
     owner = "91861";
