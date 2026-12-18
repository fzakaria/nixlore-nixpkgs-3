From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mendeley: 2.153.0 -> 2.154.0
Date: Fri, 18 Dec 2026 00:00:14 +0000
Message-ID: <604008.patch.b77bfb70eb21@nixpkgs.nixlore.dev>
In-Reply-To: <604008@nixpkgs.nixlore.dev>
References: <604008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604008/commits/b77bfb70eb215341f9d81e586db71d551a19e260
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mendeley/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/mendeley/package.nix b/pkgs/by-name/me/mendeley/package.nix
index 7ea92a57a1ba..aad1fac4c30b 100644
--- a/pkgs/by-name/me/mendeley/package.nix
+++ b/pkgs/by-name/me/mendeley/package.nix
@@ -6,11 +6,11 @@
 
 appimageTools.wrapType2 (finalAttrs: {
   pname = "mendeley";
-  version = "2.153.0";
+  version = "2.154.0";
 
   src = fetchurl {
     url = "https://static.mendeley.com/bin/desktop/mendeley-reference-manager-${finalAttrs.version}-x86_64.AppImage";
-    hash = "sha256-Jpb7bNLDECha6aOHQtJuqTTlOidiiEaKntm/TXCUnhY=";
+    hash = "sha256-1enptkGb7U4oKUrhZB8nEKgqA0OQspYuxl2GbEatYzk=";
   };
 
   strictDeps = true;
