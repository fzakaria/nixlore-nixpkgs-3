From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] troubadix: 26.11.0 -> 26.12.1
Date: Sat, 19 Dec 2026 10:46:19 +0000
Message-ID: <604604.patch.e565b41f7254@nixpkgs.nixlore.dev>
In-Reply-To: <604604@nixpkgs.nixlore.dev>
References: <604604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604604/commits/e565b41f7254a77772f9533e0281c01b615f10fe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/troubadix/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/troubadix/package.nix b/pkgs/by-name/tr/troubadix/package.nix
index 9268444a4fda..67681013c4dd 100644
--- a/pkgs/by-name/tr/troubadix/package.nix
+++ b/pkgs/by-name/tr/troubadix/package.nix
@@ -8,14 +8,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "troubadix";
-  version = "26.11.0";
+  version = "26.12.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "greenbone";
     repo = "troubadix";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-w05VRVNS4zLd0FyhknVUNKTtvy5ZNyVZ2+6p4pBQrtg=";
+    hash = "sha256-TYk0q9IzM2P31LJV+aYbQMuaBPg3K2C5UkqlUXQHwzo=";
   };
 
   pythonRelaxDeps = [
