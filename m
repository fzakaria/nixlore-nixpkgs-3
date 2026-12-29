From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] python3Packages.serializable: 1.8.9 -> 2.1.1
Date: Tue, 29 Dec 2026 20:23:58 +0000
Message-ID: <609091.patch.f8ce613ce0d1@nixpkgs.nixlore.dev>
In-Reply-To: <609091@nixpkgs.nixlore.dev>
References: <609091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609091/commits/f8ce613ce0d135cb52722b5b028e27d8e16b31ba
X-GitHub-Login: charmoniumQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/serializable/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/serializable/default.nix b/pkgs/development/python-modules/serializable/default.nix
index df2dbb847e66..948e5fcbc317 100644
--- a/pkgs/development/python-modules/serializable/default.nix
+++ b/pkgs/development/python-modules/serializable/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "serializable";
-  version = "1.8.9";
+  version = "2.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openvax";
     repo = "serializable";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1tSMdfFxaqgE1roZSoxSXgkyKhXBAcJWEcgvG6wRDvs=";
+    hash = "sha256-TNyxuIGS6bMsebdmNyO17J8hcscqiAn1DbxRsfYyOMw=";
   };
 
   build-system = [ setuptools ];
