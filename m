From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.precis-i18n: 1.1.2 -> 1.1.3
Date: Tue, 22 Dec 2026 00:05:59 +0000
Message-ID: <605775.patch.556e1ea5b681@nixpkgs.nixlore.dev>
In-Reply-To: <605775@nixpkgs.nixlore.dev>
References: <605775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605775/commits/556e1ea5b6815663b36f5e0bbeb0d8d4420074dd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/precis-i18n/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/precis-i18n/default.nix b/pkgs/development/python-modules/precis-i18n/default.nix
index 68f1471d2869..3fe428683b1e 100644
--- a/pkgs/development/python-modules/precis-i18n/default.nix
+++ b/pkgs/development/python-modules/precis-i18n/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "precis-i18n";
-  version = "1.1.2";
+  version = "1.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "byllyfish";
     repo = "precis_i18n";
     tag = "v${version}";
-    hash = "sha256-ZMj9KqiPVrpmq4/FweLMDxWQVQEtykimNhMTS9Mh5QY=";
+    hash = "sha256-kuziwlQ9pUSh7pPTR1z48FBUXHfc4e0QajXGHliAR6U=";
   };
 
   build-system = [ setuptools ];
