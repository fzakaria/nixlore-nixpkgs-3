From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scikit-posthocs: 0.18.0 -> 0.19.0
Date: Sat, 19 Dec 2026 02:35:32 +0000
Message-ID: <604488.patch.ce11bc3d063d@nixpkgs.nixlore.dev>
In-Reply-To: <604488@nixpkgs.nixlore.dev>
References: <604488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604488/commits/ce11bc3d063d1ccbe233e686bc633a1fe860eac3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scikit-posthocs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scikit-posthocs/default.nix b/pkgs/development/python-modules/scikit-posthocs/default.nix
index 4f19116d97dd..a1540e605799 100644
--- a/pkgs/development/python-modules/scikit-posthocs/default.nix
+++ b/pkgs/development/python-modules/scikit-posthocs/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "scikit-posthocs";
-  version = "0.18.0";
+  version = "0.19.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "maximtrp";
     repo = "scikit-posthocs";
     tag = "v${version}";
-    hash = "sha256-9WfQs6zswZ9PaCjY4OZyC1CbCOMhkfnV7/LqX0ZV6zo=";
+    hash = "sha256-60FKs7uogRxfrGK5b4HScVkdTOCaLAR4LpmH4kW1f8Y=";
   };
 
   build-system = [ setuptools ];
