From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keeper-commander: 18.1.12 -> 18.2.0
Date: Mon, 21 Dec 2026 23:23:13 +0000
Message-ID: <605760.patch.926c65ba86b7@nixpkgs.nixlore.dev>
In-Reply-To: <605760@nixpkgs.nixlore.dev>
References: <605760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605760/commits/926c65ba86b734abcbe4ce8860b1db6559a0503b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keeper-commander/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ke/keeper-commander/package.nix b/pkgs/by-name/ke/keeper-commander/package.nix
index e73d0655f63b..e6f003c5abaf 100644
--- a/pkgs/by-name/ke/keeper-commander/package.nix
+++ b/pkgs/by-name/ke/keeper-commander/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "keeper-commander";
-  version = "18.1.12";
+  version = "18.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Keeper-Security";
     repo = "Commander";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fZhPQirk8OvbIoeg9GNGs4dzm0esNEVkL8G/Q2bpFQY=";
+    hash = "sha256-mzix8arMauyJAFCbzv8vuQRSiu81AP1H/hk3t1Hqq+o=";
   };
 
   build-system = with python3Packages; [
