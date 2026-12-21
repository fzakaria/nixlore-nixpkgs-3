From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyicloud: 2026.11.2 -> 2026.12.4
Date: Mon, 21 Dec 2026 06:37:19 +0000
Message-ID: <605361.patch.a8591e89331f@nixpkgs.nixlore.dev>
In-Reply-To: <605361@nixpkgs.nixlore.dev>
References: <605361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605361/commits/a8591e89331f4a0d00e2c24f6943ab2f77e11dd9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyicloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyicloud/default.nix b/pkgs/development/python-modules/pyicloud/default.nix
index 3d6e8ad3072c..d44c7aad175f 100644
--- a/pkgs/development/python-modules/pyicloud/default.nix
+++ b/pkgs/development/python-modules/pyicloud/default.nix
@@ -29,14 +29,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyicloud";
-  version = "2026.11.2";
+  version = "2026.12.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "timlaing";
     repo = "pyicloud";
     tag = finalAttrs.version;
-    hash = "sha256-zAyitxluJcpumGPNhpnFoMpkJet+yfq+609WboKMKF4=";
+    hash = "sha256-38h0VyWyqH1zaFVBrGj8JWkc5v43LW/pvpn6H2c8jks=";
   };
 
   postPatch = ''
