From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mizani: 0.14.6 -> 0.15.0a2
Date: Wed, 30 Dec 2026 23:06:01 +0000
Message-ID: <609602.patch.58b6d5a6ebef@nixpkgs.nixlore.dev>
In-Reply-To: <609602@nixpkgs.nixlore.dev>
References: <609602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609602/commits/58b6d5a6ebefab15071f6b622c7d199fd4fb5831
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mizani/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mizani/default.nix b/pkgs/development/python-modules/mizani/default.nix
index 577591f07d28..cf19b14e9b41 100644
--- a/pkgs/development/python-modules/mizani/default.nix
+++ b/pkgs/development/python-modules/mizani/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mizani";
-  version = "0.14.6";
+  version = "0.15.0a2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "has2k1";
     repo = "mizani";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YbBHgfcyyK5hCjeILgvl03+uWsOJwLF55UKecd8g4Y0=";
+    hash = "sha256-FV1UzU5Ey+PVxgy79aU+1crEWYBzmb0damdkv0FSHpw=";
   };
 
   build-system = [ setuptools-scm ];
