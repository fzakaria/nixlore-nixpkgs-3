From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/81] ldap-manager: 1.9.1 -> 1.11.0
Date: Sat, 26 Dec 2026 17:02:39 +0000
Message-ID: <607698.patch.d903d832b4e1@nixpkgs.nixlore.dev>
In-Reply-To: <607698@nixpkgs.nixlore.dev>
References: <607698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607698/commits/d903d832b4e1c3890826292a13f139a799efb4bb
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ld/ldap-manager/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ld/ldap-manager/package.nix b/pkgs/by-name/ld/ldap-manager/package.nix
index 49f6d71b4c2d..d32235a36188 100644
--- a/pkgs/by-name/ld/ldap-manager/package.nix
+++ b/pkgs/by-name/ld/ldap-manager/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "ldap-manager";
-  version = "1.9.1";
+  version = "1.11.0";
 
   src = fetchFromGitHub {
     owner = "netresearch";
     repo = "ldap-manager";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ptSpmvb3XwM0XmRSZ/MTAeg3kc8kZG33idv0lU9flk8=";
+    hash = "sha256-K7ioMJpoYQNCLG2GWIt6Xh/hmGVAQ4PSZEjRSiKSCuI=";
   };
 
-  vendorHash = "sha256-T8OgZAEtgZSPynGdhNDiHvahALihP0QE1nGj02kx3JI=";
+  vendorHash = "sha256-uUQE668pDouR3t0BLyxgvm/km11FRcuERjJNEzWFjns=";
 
   excludedPackages = [
     "internal/e2e"
