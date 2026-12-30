From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] freehand: 0.2.1 -> 0.2.2
Date: Wed, 30 Dec 2026 18:08:09 +0000
Message-ID: <609518.patch.cdb0b3e6eaa3@nixpkgs.nixlore.dev>
In-Reply-To: <609518@nixpkgs.nixlore.dev>
References: <609518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609518/commits/cdb0b3e6eaa37c9f995a5719cc28430dda48bdd6
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freehand/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/freehand/package.nix b/pkgs/by-name/fr/freehand/package.nix
index 4af9d9900031..08d0d56013aa 100644
--- a/pkgs/by-name/fr/freehand/package.nix
+++ b/pkgs/by-name/fr/freehand/package.nix
@@ -5,15 +5,15 @@
   versionCheckHook,
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
-  pname = "freehand";
-  version = "0.2.1";
+  pname = "freehand-ai";
+  version = "0.2.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "FreeHand";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-n+oRhY0WNkGKYyriPGnq0i6Kh4jJxECVYbnAVgxsaRc=";
+    hash = "sha256-2K3lixUyYd912xXspzf8odKyj858g88Ye++oxy+YmwY=";
   };
 
   build-system = with python3Packages; [ setuptools ];
