From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.quart-cors: 0.8.0 -> 0.9.0
Date: Thu, 31 Dec 2026 19:30:59 +0000
Message-ID: <609928.patch.974a0c78c6e2@nixpkgs.nixlore.dev>
In-Reply-To: <609928@nixpkgs.nixlore.dev>
References: <609928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609928/commits/974a0c78c6e2d1e6cbd8034aa82d03885d8bddde
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/quart-cors/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/quart-cors/default.nix b/pkgs/development/python-modules/quart-cors/default.nix
index 05097965ad07..b7767c29096d 100644
--- a/pkgs/development/python-modules/quart-cors/default.nix
+++ b/pkgs/development/python-modules/quart-cors/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "quart-cors";
-  version = "0.8.0";
+  version = "0.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pgjones";
     repo = "quart-cors";
     tag = version;
-    hash = "sha256-f+l+j0bjzi5FTwJzdXNyCgh3uT4zldpg22ZOgW1Wub4=";
+    hash = "sha256-g5daZGztk5DtuQ8GANSCuolL8GVXlZ2y18rbJeA0jrY=";
   };
 
   build-system = [ pdm-backend ];
