From: "Filip Jani" <54062667+fifal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ranger: change pname to ranger-fm
Date: Fri, 25 Dec 2026 09:57:27 +0000
Message-ID: <607165.patch.c1fe22e7caa9@nixpkgs.nixlore.dev>
In-Reply-To: <607165@nixpkgs.nixlore.dev>
References: <607165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607165/commits/c1fe22e7caa93453e453585e355a53c615884fe5
X-GitHub-Login: fifal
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
 
