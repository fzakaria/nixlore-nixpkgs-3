From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/57] postfix-tlspol: 1.16.0 -> 1.17.1
Date: Sat, 26 Dec 2026 21:42:10 +0000
Message-ID: <607782.patch.150427b20cd1@nixpkgs.nixlore.dev>
In-Reply-To: <607782@nixpkgs.nixlore.dev>
References: <607782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607782/commits/150427b20cd1653841e60268a79ed16e2900e923
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Zuplu/postfix-tlspol/compare/v1.16.0...v1.17.1

Changelog: https://github.com/Zuplu/postfix-tlspol/releases/tag/v1.17.1
(cherry picked from commit d2028ec4bd037189e9a2ac4a962024b52366ffb8)
---
 pkgs/by-name/po/postfix-tlspol/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/postfix-tlspol/package.nix b/pkgs/by-name/po/postfix-tlspol/package.nix
index 33db9aff949f..ba0c92d973f3 100644
--- a/pkgs/by-name/po/postfix-tlspol/package.nix
+++ b/pkgs/by-name/po/postfix-tlspol/package.nix
@@ -7,13 +7,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "postfix-tlspol";
-  version = "1.16.0";
+  version = "1.17.1";
 
   src = fetchFromGitHub {
     owner = "Zuplu";
     repo = "postfix-tlspol";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-afGhn8QuZxDuk3KknUVoaJwidZMs85inKwtUU50F20c=";
+    hash = "sha256-ml8RXXsgw01aXC+ZlAfNVvbj9ZMBphgBZbO84lsxjhw=";
   };
 
   vendorHash = null;
