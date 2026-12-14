From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cyipopt: 1.7.0 -> 1.8.0
Date: Mon, 14 Dec 2026 14:35:54 +0000
Message-ID: <602345.patch.33d5db5a4d60@nixpkgs.nixlore.dev>
In-Reply-To: <602345@nixpkgs.nixlore.dev>
References: <602345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602345/commits/33d5db5a4d60ac30460703d474b1e2af04c2bc85
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cyipopt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cyipopt/default.nix b/pkgs/development/python-modules/cyipopt/default.nix
index 65223bf93c1f..7eee446447fd 100644
--- a/pkgs/development/python-modules/cyipopt/default.nix
+++ b/pkgs/development/python-modules/cyipopt/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cyipopt";
-  version = "1.7.0";
+  version = "1.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mechmotum";
     repo = "cyipopt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qHOI4Bpjlz26FnqI2MOOCcKgD8FtocScLYGdXvc5zNU=";
+    hash = "sha256-gxkOD9uKC4I+qrTxULxD/kBe8NXtIBn/OW3VQM7DKYU=";
   };
 
   nativeBuildInputs = [ pkg-config ];
