From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytouchline-extended: 1.4.1 -> 1.5.0
Date: Thu, 24 Dec 2026 22:12:16 +0000
Message-ID: <607065.patch.cfc554af0657@nixpkgs.nixlore.dev>
In-Reply-To: <607065@nixpkgs.nixlore.dev>
References: <607065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607065/commits/cfc554af065785993b7ba60025ca3f10372b1152
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytouchline-extended/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytouchline-extended/default.nix b/pkgs/development/python-modules/pytouchline-extended/default.nix
index f7a602c773b6..02b2dc7945cb 100644
--- a/pkgs/development/python-modules/pytouchline-extended/default.nix
+++ b/pkgs/development/python-modules/pytouchline-extended/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pytouchline-extended";
-  version = "1.4.1";
+  version = "1.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "brondum";
     repo = "pytouchline";
     tag = finalAttrs.version;
-    hash = "sha256-lRvP5BmpjWKOnWfnJGaZem7tkVoZWn/LU8Neu6bmykM=";
+    hash = "sha256-CVU1uPVIzoNLpgx2oaDH1uE9Xyu6c/7FsU+HqdgOIHY=";
   };
 
   postPatch = ''
