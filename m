From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchtastic: 0.11.5 -> 0.11.6
Date: Wed, 23 Dec 2026 01:36:11 +0000
Message-ID: <606237.patch.25423fd8043c@nixpkgs.nixlore.dev>
In-Reply-To: <606237@nixpkgs.nixlore.dev>
References: <606237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606237/commits/25423fd8043c3ee67898201f68483e6c77658837
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/fetchtastic/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fe/fetchtastic/package.nix b/pkgs/by-name/fe/fetchtastic/package.nix
index 34b5aaf2d22d..d12ab9deff7a 100644
--- a/pkgs/by-name/fe/fetchtastic/package.nix
+++ b/pkgs/by-name/fe/fetchtastic/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "fetchtastic";
-  version = "0.11.5";
+  version = "0.11.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jeremiah-k";
     repo = "fetchtastic";
     tag = finalAttrs.version;
-    hash = "sha256-D/qCqjgG3weVV2hBnOTEmtlsmhHo869/FeeX/zG+mV4=";
+    hash = "sha256-0p52v+wbuzR8sMwIBkIoVrggKJefrQuyY+upTLGfgKU=";
   };
 
   pythonRelaxDeps = [ "platformdirs" ];
