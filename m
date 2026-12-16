From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flexget: 3.22.17 -> 3.22.23
Date: Wed, 16 Dec 2026 18:12:29 +0000
Message-ID: <603317.patch.c6605dddf2b2@nixpkgs.nixlore.dev>
In-Reply-To: <603317@nixpkgs.nixlore.dev>
References: <603317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603317/commits/c6605dddf2b28a5d31ad9272eb4c06446fdfd428
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flexget/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flexget/package.nix b/pkgs/by-name/fl/flexget/package.nix
index 46c2acc2383f..2afcfb0d1aa6 100644
--- a/pkgs/by-name/fl/flexget/package.nix
+++ b/pkgs/by-name/fl/flexget/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "flexget";
-  version = "3.22.17";
+  version = "3.22.23";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Flexget";
     repo = "Flexget";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UyvF9r5BOVYfQcAvSDlh+rAOSCSIvn4zHIXiKv83sus=";
+    hash = "sha256-SVd8Eu8JL5sQIqbKcaiUpIYMSj5TijIXnLTMmMOMPwA=";
   };
 
   pythonRelaxDeps = true;
