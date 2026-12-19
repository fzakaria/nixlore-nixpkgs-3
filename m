From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiohomematic-config: 2026.11.1 -> 2026.12.0
Date: Sat, 19 Dec 2026 07:49:42 +0000
Message-ID: <604563.patch.e9f513638185@nixpkgs.nixlore.dev>
In-Reply-To: <604563@nixpkgs.nixlore.dev>
References: <604563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604563/commits/e9f513638185dc0fcc537798589932afa63c64c5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiohomematic-config/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiohomematic-config/default.nix b/pkgs/development/python-modules/aiohomematic-config/default.nix
index 96e75c6a3215..75b836021763 100644
--- a/pkgs/development/python-modules/aiohomematic-config/default.nix
+++ b/pkgs/development/python-modules/aiohomematic-config/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiohomematic-config";
-  version = "2026.11.1";
+  version = "2026.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sukramj";
     repo = "aiohomematic-config";
     tag = finalAttrs.version;
-    hash = "sha256-KEEeTEz/5+QEk8IM6ZOGLuIC6MR8xrnntg3ef4mmc9M=";
+    hash = "sha256-reRct286m4PuJPleC3jWWX1vvuefzIUEZd4w5lZj8o8=";
   };
 
   build-system = [ setuptools ];
