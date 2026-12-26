From: "Filip Jani" <54062667+fifal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] ranger: change pname to ranger-fm
Date: Sat, 26 Dec 2026 20:32:05 +0000
Message-ID: <607759.patch.c1fe22e7caa9@nixpkgs.nixlore.dev>
In-Reply-To: <607759@nixpkgs.nixlore.dev>
References: <607759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607759/commits/c1fe22e7caa93453e453585e355a53c615884fe5
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/ranger/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ra/ranger/package.nix b/pkgs/by-name/ra/ranger/package.nix
index 29aca5a74aea..8b92bc367ee7 100644
--- a/pkgs/by-name/ra/ranger/package.nix
+++ b/pkgs/by-name/ra/ranger/package.nix
@@ -18,7 +18,7 @@
 }:
 
 python3Packages.buildPythonApplication {
-  pname = "ranger";
+  pname = "ranger-fm";
   version = "1.9.4-unstable-2026-11-26";
   pyproject = true;
 
