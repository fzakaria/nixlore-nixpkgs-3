From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/86] python3Packages.pytibber: 0.39.1 -> 0.41.0
Date: Sat, 08 Aug 2026 19:58:49 +0000
Message-ID: <550583.patch.a64d3afb01d3@nixpkgs.nixlore.dev>
In-Reply-To: <550583@nixpkgs.nixlore.dev>
References: <550583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550583/commits/a64d3afb01d308abbfb1ed7352f6af251f1525c0
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytibber/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytibber/default.nix b/pkgs/development/python-modules/pytibber/default.nix
index 2f0c2b76f6d5..657d9f20002d 100644
--- a/pkgs/development/python-modules/pytibber/default.nix
+++ b/pkgs/development/python-modules/pytibber/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pytibber";
-  version = "0.39.1";
+  version = "0.41.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Danielhiversen";
     repo = "pyTibber";
     tag = finalAttrs.version;
-    hash = "sha256-Yac69G3ZQfeeZ1NNzlONmXS6buYALMCCCpdVnSU56N8=";
+    hash = "sha256-QOYr3VxZgBEsijpZ67ocmWxzsswHk2zpFLcbnsMXK8A=";
   };
 
   build-system = [ setuptools ];
