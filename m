From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.growattserver: 2.3.2 -> 2.4.0
Date: Sun, 20 Dec 2026 18:06:39 +0000
Message-ID: <605146.patch.68d220e5ecd8@nixpkgs.nixlore.dev>
In-Reply-To: <605146@nixpkgs.nixlore.dev>
References: <605146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605146/commits/68d220e5ecd83b029d0e03f90827d1a5b03a2af3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/growattserver/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/growattserver/default.nix b/pkgs/development/python-modules/growattserver/default.nix
index 23b7497647cb..2946c1a86a21 100644
--- a/pkgs/development/python-modules/growattserver/default.nix
+++ b/pkgs/development/python-modules/growattserver/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "growattserver";
-  version = "2.3.2";
+  version = "2.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "indykoning";
     repo = "PyPi_GrowattServer";
     tag = finalAttrs.version;
-    hash = "sha256-JComdlkI2C7DMhl55dcqx2qnDAHMmbP1QkNZ9/Ut1RI=";
+    hash = "sha256-tvZqboZXPc5c7JmvtYerZNprSAmNMbcPB1k1fm0Et+s=";
   };
 
   build-system = [ setuptools ];
