From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] doona: fix version date
Date: Thu, 21 May 2026 14:27:54 +0000
Message-ID: <522675.patch.eb05c849ddb1@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/eb05c849ddb19c2b2acf29114f158bc88ad7c926
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/wireghoul/doona/commit/master was made at 2022-02-17
---
 pkgs/by-name/do/doona/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/doona/package.nix b/pkgs/by-name/do/doona/package.nix
index 24ee22f557e7..9f621dba14a1 100644
--- a/pkgs/by-name/do/doona/package.nix
+++ b/pkgs/by-name/do/doona/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "doona";
-  version = "0-unstable-2019-03-08";
+  version = "0-unstable-2022-02-17";
 
   src = fetchFromGitHub {
     owner = "wireghoul";
