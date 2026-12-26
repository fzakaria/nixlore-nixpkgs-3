From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] regclient: 0.12.0 -> 0.12.1
Date: Sat, 26 Dec 2026 22:32:36 +0000
Message-ID: <607800.patch.95beeba32d61@nixpkgs.nixlore.dev>
In-Reply-To: <607800@nixpkgs.nixlore.dev>
References: <607800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607800/commits/95beeba32d618869eb6d22bd6b37646c88591533
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/regclient/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/regclient/package.nix b/pkgs/by-name/re/regclient/package.nix
index 22057b941ab1..a1314a728b4d 100644
--- a/pkgs/by-name/re/regclient/package.nix
+++ b/pkgs/by-name/re/regclient/package.nix
@@ -19,15 +19,15 @@ in
 
 buildGoModule (finalAttrs: {
   pname = "regclient";
-  version = "0.12.0";
+  version = "0.12.1";
 
   src = fetchFromGitHub {
     owner = "regclient";
     repo = "regclient";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-okj9qlKZhd400RXM1S7JhwOgwYhTTw/30iAMgUupbig=";
+    sha256 = "sha256-2H4YEl8fztZZohr5XpgwO3o4jmm5s7/mHN5Q5db4+iQ=";
   };
-  vendorHash = "sha256-ZpC3qmPc5FqzwZakaM2I89wjqa5pfKKGRQ53bGi+5fg=";
+  vendorHash = "sha256-qstaL4OYDZZWG0RjhzoNUEqqkS30TuHdYpuOtBcNJe8=";
 
   outputs = [ "out" ] ++ bins;
 
