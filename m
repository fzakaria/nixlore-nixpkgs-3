From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] speedify: 17.3.0-12956 -> 17.4.0-12958
Date: Thu, 24 Dec 2026 19:09:14 +0000
Message-ID: <607000.patch.986a0ff5374d@nixpkgs.nixlore.dev>
In-Reply-To: <607000@nixpkgs.nixlore.dev>
References: <607000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607000/commits/986a0ff5374dc4c0b09b5c23b0e7c7be509c839c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/speedify/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/speedify/package.nix b/pkgs/by-name/sp/speedify/package.nix
index a0cde1a4d824..fe65fddbecbe 100644
--- a/pkgs/by-name/sp/speedify/package.nix
+++ b/pkgs/by-name/sp/speedify/package.nix
@@ -9,11 +9,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "speedify";
-  version = "17.3.0-12956";
+  version = "17.4.0-12958";
 
   src = fetchurl {
     url = "https://apt.connectify.me/pool/main/s/speedify/speedify_${finalAttrs.version}_amd64.deb";
-    hash = "sha256-lD61i3l4lxTUvTTehIBo/yHPgAUDSudzbkJHmDQSKqs=";
+    hash = "sha256-DRyIKe9f2azcl3I9DvEtdVwvXHknZU0zI7TbXoGvyb4=";
   };
 
   nativeBuildInputs = [
