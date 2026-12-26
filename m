From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dep-scan: fix build
Date: Sat, 26 Dec 2026 03:09:04 +0000
Message-ID: <607483.patch.a6a6ac109b57@nixpkgs.nixlore.dev>
In-Reply-To: <607483@nixpkgs.nixlore.dev>
References: <607483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607483/commits/a6a6ac109b574504c5295e51e11e04dc97dbb623
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/de/dep-scan/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/dep-scan/package.nix b/pkgs/by-name/de/dep-scan/package.nix
index 81512ad4db9f..46e9e59f7eb1 100644
--- a/pkgs/by-name/de/dep-scan/package.nix
+++ b/pkgs/by-name/de/dep-scan/package.nix
@@ -11,7 +11,7 @@
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
-  pname = "dep-scan";
+  pname = "owasp-depscan";
   version = "6.3.2";
   pyproject = true;
 
