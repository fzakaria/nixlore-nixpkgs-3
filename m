From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ldap-manager: 1.9.0 -> 1.9.1
Date: Mon, 14 Dec 2026 06:44:57 +0000
Message-ID: <602220.patch.7399614b918c@nixpkgs.nixlore.dev>
In-Reply-To: <602220@nixpkgs.nixlore.dev>
References: <602220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602220/commits/7399614b918ca12729c16272e2dbb8846e964b23
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ld/ldap-manager/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ld/ldap-manager/package.nix b/pkgs/by-name/ld/ldap-manager/package.nix
index 75e77f178a78..49f6d71b4c2d 100644
--- a/pkgs/by-name/ld/ldap-manager/package.nix
+++ b/pkgs/by-name/ld/ldap-manager/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "ldap-manager";
-  version = "1.9.0";
+  version = "1.9.1";
 
   src = fetchFromGitHub {
     owner = "netresearch";
     repo = "ldap-manager";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Z5/NcIYJKJE4d47u8gxJWYVbXD4stnpMXtIYReUc2MM=";
+    hash = "sha256-ptSpmvb3XwM0XmRSZ/MTAeg3kc8kZG33idv0lU9flk8=";
   };
 
-  vendorHash = "sha256-oN/iLnvQylqRk7XixlWH7AVWqJq9PTCMhYwNG1mCU3g=";
+  vendorHash = "sha256-T8OgZAEtgZSPynGdhNDiHvahALihP0QE1nGj02kx3JI=";
 
   excludedPackages = [
     "internal/e2e"
