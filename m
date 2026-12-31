From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sope: 5.12.14 -> 5.12.15
Date: Thu, 31 Dec 2026 00:55:27 +0000
Message-ID: <609656.patch.5900e10f5ad1@nixpkgs.nixlore.dev>
In-Reply-To: <609656@nixpkgs.nixlore.dev>
References: <609656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609656/commits/5900e10f5ad1f553e4c0cb8ef04ec26f7be5907a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sope/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/sope/package.nix b/pkgs/by-name/so/sope/package.nix
index dc1f0de15f75..7a61f06e53be 100644
--- a/pkgs/by-name/so/sope/package.nix
+++ b/pkgs/by-name/so/sope/package.nix
@@ -14,13 +14,13 @@
 
 clangStdenv.mkDerivation rec {
   pname = "sope";
-  version = "5.12.14";
+  version = "5.12.15";
 
   src = fetchFromGitHub {
     owner = "Alinto";
     repo = "sope";
     rev = "SOPE-${version}";
-    hash = "sha256-vvjvnSQSwnmD1K/YQmBU5jZr0OmBUNqCzhPRRZmZ4qo=";
+    hash = "sha256-D9ohjuO+Mvd0o79jqgeVqJ7PlniY2aSUBIXASIMlOdg=";
   };
 
   postPatch = ''
