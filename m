From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.airos: 0.6.15 -> 0.7.0
Date: Mon, 07 Dec 2026 17:07:30 +0000
Message-ID: <598828.patch.4c5ba4bfcb46@nixpkgs.nixlore.dev>
In-Reply-To: <598828@nixpkgs.nixlore.dev>
References: <598828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598828/commits/4c5ba4bfcb4677bdf90c10457e5fe2f63efca532
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/airos/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/airos/default.nix b/pkgs/development/python-modules/airos/default.nix
index 1ce6303ca430..169ec7109052 100644
--- a/pkgs/development/python-modules/airos/default.nix
+++ b/pkgs/development/python-modules/airos/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "airos";
-  version = "0.6.15";
+  version = "0.7.0";
   pyproject = true;
 
   disabled = pythonOlder "3.13";
@@ -23,7 +23,7 @@ buildPythonPackage (finalAttrs: {
     owner = "CoMPaTech";
     repo = "python-airos";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mgZPsxJFivZj01wftZB51taXBrlCnKz+TXaRUlx5lFg=";
+    hash = "sha256-n0XNhyr2cE+IVl0U4Tvrr3p3Ikjzmmat8zKEXzndrkA=";
   };
 
   build-system = [ setuptools_80 ];
