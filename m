From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyvicare: 2.67.0 -> 2.70.0
Date: Wed, 09 Dec 2026 22:39:03 +0000
Message-ID: <600063.patch.0d4e7d9254a9@nixpkgs.nixlore.dev>
In-Reply-To: <600063@nixpkgs.nixlore.dev>
References: <600063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600063/commits/0d4e7d9254a91bd7acd004a200ea5c03d396171c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyvicare/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyvicare/default.nix b/pkgs/development/python-modules/pyvicare/default.nix
index c30e9bbca4a5..c93f354434c7 100644
--- a/pkgs/development/python-modules/pyvicare/default.nix
+++ b/pkgs/development/python-modules/pyvicare/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyvicare";
-  version = "2.67.0";
+  version = "2.70.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openviess";
     repo = "PyViCare";
     tag = finalAttrs.version;
-    hash = "sha256-8rzjrr7fWwyD22HRtBM6Esaun4Cu74XEmXaYwY066gk=";
+    hash = "sha256-U0x3/hCGbDSheHYrwjZaDBtH06dyBGg0DYs5Kpdc5tE=";
   };
 
   build-system = [ hatchling ];
