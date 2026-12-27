From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.drf-orjson-renderer: 1.8.0 -> 2.0.0
Date: Sun, 27 Dec 2026 20:22:59 +0000
Message-ID: <608204.patch.547420303932@nixpkgs.nixlore.dev>
In-Reply-To: <608204@nixpkgs.nixlore.dev>
References: <608204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608204/commits/547420303932ca86890ac8484a2724ebae7a76df
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/drf-orjson-renderer/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/drf-orjson-renderer/default.nix b/pkgs/development/python-modules/drf-orjson-renderer/default.nix
index 8dd94574fdf7..0403aad34503 100644
--- a/pkgs/development/python-modules/drf-orjson-renderer/default.nix
+++ b/pkgs/development/python-modules/drf-orjson-renderer/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "drf-orjson-renderer";
-  version = "1.8.0";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "brianjbuck";
     repo = "drf_orjson_renderer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PMVb+BtTl25BsftQhYlKdEhGhhH3HTlROVYsm+7PBjY=";
+    hash = "sha256-hpxaCHBBvT4zWYngrxdj1tyqtVMdX81TmEucgvxfXm0=";
   };
 
   build-system = [ setuptools ];
