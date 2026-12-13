From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.gcal-sync: 9.2.2 -> 9.3.0
Date: Sun, 13 Dec 2026 23:24:08 +0000
Message-ID: <602116.patch.a28c24dc5a50@nixpkgs.nixlore.dev>
In-Reply-To: <602116@nixpkgs.nixlore.dev>
References: <602116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602116/commits/a28c24dc5a5018e9acfae3b46d50861deddc0491
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/allenporter/gcal_sync/compare/9.2.2...9.3.0

Changelog: https://github.com/allenporter/gcal_sync/releases/tag/9.3.0
---
 pkgs/development/python-modules/gcal-sync/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gcal-sync/default.nix b/pkgs/development/python-modules/gcal-sync/default.nix
index 73e80bb87018..e968e6563820 100644
--- a/pkgs/development/python-modules/gcal-sync/default.nix
+++ b/pkgs/development/python-modules/gcal-sync/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "gcal-sync";
-  version = "9.2.2";
+  version = "9.3.0";
   pyproject = true;
 
   disabled = pythonOlder "3.13";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "allenporter";
     repo = "gcal_sync";
     tag = version;
-    hash = "sha256-2bcPUo5c3AK65m7cHZhjAut49//+vAaQDFzcMXxrDlU=";
+    hash = "sha256-CH0y4cd9pkVeAfAvC5A3nPoFiBGzb95WqRthOPv9DNM=";
   };
 
   build-system = [ setuptools ];
