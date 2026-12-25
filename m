From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mycli: 2.32.0 -> 2.34.0
Date: Fri, 25 Dec 2026 08:50:11 +0000
Message-ID: <607146.patch.170ff9d76dc0@nixpkgs.nixlore.dev>
In-Reply-To: <607146@nixpkgs.nixlore.dev>
References: <607146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607146/commits/170ff9d76dc0b56c9cef3c0735a48a3833fab9c4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/mycli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/my/mycli/package.nix b/pkgs/by-name/my/mycli/package.nix
index 7b1049a4ea6e..f10c0faa9e49 100644
--- a/pkgs/by-name/my/mycli/package.nix
+++ b/pkgs/by-name/my/mycli/package.nix
@@ -6,7 +6,7 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mycli";
-  version = "2.32.0";
+  version = "2.34.0";
   pyproject = true;
 
   # test_ssh_tunnel.py binds to localhost to find a free port; the darwin
@@ -17,7 +17,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "dbcli";
     repo = "mycli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3Di1YoLR2x87Fjswi2h4trewYgi2gCsSx5fdu1eThYc=";
+    hash = "sha256-i8cCTGEoA8Zh9a5trkNGcCNG6eebkraXGqYfyoSY+kg=";
   };
 
   pythonRelaxDeps = [
