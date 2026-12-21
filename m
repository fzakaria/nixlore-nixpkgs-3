From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] msoffcrypto-tool: 6.1.0 -> 6.1.2
Date: Mon, 21 Dec 2026 18:04:07 +0000
Message-ID: <605631.patch.ef4fb27479c1@nixpkgs.nixlore.dev>
In-Reply-To: <605631@nixpkgs.nixlore.dev>
References: <605631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605631/commits/ef4fb27479c15775a082f0860c8d329e6ec30d62
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/msoffcrypto-tool/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/msoffcrypto-tool/default.nix b/pkgs/development/python-modules/msoffcrypto-tool/default.nix
index 6bace9d5e2e1..087219befccb 100644
--- a/pkgs/development/python-modules/msoffcrypto-tool/default.nix
+++ b/pkgs/development/python-modules/msoffcrypto-tool/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "msoffcrypto-tool";
-  version = "6.1.0";
+  version = "6.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nolze";
     repo = "msoffcrypto-tool";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cMFtmSeozq6fQTkFY0e4N9zPzZcVecMaQWb1naLFj1A=";
+    hash = "sha256-vM4o3X5oUL/SyyozF6yBp0JzqleiKoLGbEBIxgepXuE=";
   };
 
   build-system = [ poetry-core ];
