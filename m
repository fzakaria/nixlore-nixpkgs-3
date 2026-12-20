From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.qpsolvers: 4.13.0 -> 4.14.0
Date: Sun, 20 Dec 2026 00:43:27 +0000
Message-ID: <604868.patch.84bacef2d35e@nixpkgs.nixlore.dev>
In-Reply-To: <604868@nixpkgs.nixlore.dev>
References: <604868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604868/commits/84bacef2d35eeeaa89ddf546cb9010b53bb515e6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qpsolvers/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/qpsolvers/default.nix b/pkgs/development/python-modules/qpsolvers/default.nix
index 7eb4ad025e03..81e046549187 100644
--- a/pkgs/development/python-modules/qpsolvers/default.nix
+++ b/pkgs/development/python-modules/qpsolvers/default.nix
@@ -29,14 +29,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "qpsolvers";
-  version = "4.13.0";
+  version = "4.14.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "qpsolvers";
     repo = "qpsolvers";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JgrfHyZ5bhD5XBuxZsASnmFU080XZs0EjdOOj5Lr1Hg=";
+    hash = "sha256-qm61oSWdOFzUjsuVHNFlws0xBaXrnpYgbuDI+1RPw4s=";
   };
 
   build-system = [ flit-core ];
