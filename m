From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lenovo-legion: 0.1.4-unstable-2026-10-24 -> 0.2.0-unstable-2026-12-30
Date: Thu, 05 Nov 2026 22:47:12 +0000
Message-ID: <583809.patch.6ed6cffc78f4@nixpkgs.nixlore.dev>
In-Reply-To: <583809@nixpkgs.nixlore.dev>
References: <583809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583809/commits/6ed6cffc78f4e222441dabf4ea2f14cfc4dbc478
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lenovo-legion/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/le/lenovo-legion/package.nix b/pkgs/by-name/le/lenovo-legion/package.nix
index 37e5155fec61..c656a442ba2d 100644
--- a/pkgs/by-name/le/lenovo-legion/package.nix
+++ b/pkgs/by-name/le/lenovo-legion/package.nix
@@ -9,14 +9,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "legion-linux";
-  version = "0.1.4-unstable-2026-10-24";
+  version = "0.2.0-unstable-2026-12-30";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "johnfanv2";
     repo = "LenovoLegionLinux";
-    rev = "468d63e62e6fdb37286a9ff9fd139bb236029d7a";
-    hash = "sha256-/BUYyWMlJAf2fuuDchyv4Y+Pf/s7XgBsVC64x9MN6SI=";
+    rev = "0a06532b14823ca1ddd28c0c00948f72cfa9c10c";
+    hash = "sha256-7KZjlFGndRcN8RN4S0SUHIx1VVIkSWQV5AnWCZf0dns=";
   };
 
   sourceRoot = "${src.name}/python/legion_linux";
