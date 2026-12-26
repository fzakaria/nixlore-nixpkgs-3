From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blink-qt: fix build
Date: Sat, 26 Dec 2026 03:11:36 +0000
Message-ID: <607484.patch.6f5c02c69a53@nixpkgs.nixlore.dev>
In-Reply-To: <607484@nixpkgs.nixlore.dev>
References: <607484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607484/commits/6f5c02c69a53ce18328d76f7c9f83d1eedc843ef
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/bl/blink-qt/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bl/blink-qt/package.nix b/pkgs/by-name/bl/blink-qt/package.nix
index 998aa03b426c..9d7e2201279b 100644
--- a/pkgs/by-name/bl/blink-qt/package.nix
+++ b/pkgs/by-name/bl/blink-qt/package.nix
@@ -14,7 +14,7 @@
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
-  pname = "blink-qt";
+  pname = "blink";
   version = "7.4.0";
   pyproject = true;
 
