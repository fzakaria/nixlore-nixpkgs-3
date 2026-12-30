From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] freehand: 0.2.1 -> 0.2.3
Date: Wed, 30 Dec 2026 18:08:09 +0000
Message-ID: <609518.patch.14852cbbd665@nixpkgs.nixlore.dev>
In-Reply-To: <609518@nixpkgs.nixlore.dev>
References: <609518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609518/commits/14852cbbd665114bfe0637fa00ac124ab68850ee
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freehand/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/freehand/package.nix b/pkgs/by-name/fr/freehand/package.nix
index 4af9d9900031..dca88e48ce1d 100644
--- a/pkgs/by-name/fr/freehand/package.nix
+++ b/pkgs/by-name/fr/freehand/package.nix
@@ -5,15 +5,15 @@
   versionCheckHook,
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
-  pname = "freehand";
-  version = "0.2.1";
+  pname = "freehand-ai";
+  version = "0.2.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "FreeHand";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-n+oRhY0WNkGKYyriPGnq0i6Kh4jJxECVYbnAVgxsaRc=";
+    hash = "sha256-7qa6W7CegWMFiliP3INjkhsJs/b82/qxABkuMDUsu6Q=";
   };
 
   build-system = with python3Packages; [ setuptools ];
