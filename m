From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] openbrf: fix version date
Date: Thu, 21 May 2026 14:28:14 +0000
Message-ID: <522675.patch.f284791119d2@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/f284791119d2be77ce7d807a944295ca2cdbd5f6
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/cfcohen/openbrf/commit/4bdc66e38def5e5184f5379c84a7558b7484c70a was made at 2016-11-03
---
 pkgs/by-name/op/openbrf/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openbrf/package.nix b/pkgs/by-name/op/openbrf/package.nix
index cd881f745853..27f1b674dbd8 100644
--- a/pkgs/by-name/op/openbrf/package.nix
+++ b/pkgs/by-name/op/openbrf/package.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation {
   pname = "openbrf";
-  version = "unstable-2016-01-09";
+  version = "unstable-2016-11-03";
 
   src = fetchFromGitHub {
     owner = "cfcohen";
