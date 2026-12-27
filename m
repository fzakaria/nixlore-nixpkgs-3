From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mcp: reduce test dependencies
Date: Sun, 27 Dec 2026 19:26:41 +0000
Message-ID: <608180.patch.014ba80bf2c5@nixpkgs.nixlore.dev>
In-Reply-To: <608180@nixpkgs.nixlore.dev>
References: <608180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608180/commits/014ba80bf2c5a95ae0cff4eb34f3fa613644d17f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mcp/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/mcp/default.nix b/pkgs/development/python-modules/mcp/default.nix
index 60a62f1c3797..af388c925663 100644
--- a/pkgs/development/python-modules/mcp/default.nix
+++ b/pkgs/development/python-modules/mcp/default.nix
@@ -36,7 +36,6 @@
   griffelib,
   inline-snapshot,
   logfire,
-  opentelemetry-sdk,
   pytest-asyncio,
   pytest-examples,
   pytest-xdist,
@@ -99,7 +98,6 @@ buildPythonPackage (finalAttrs: {
     griffelib
     inline-snapshot
     logfire
-    opentelemetry-sdk
     pytest-asyncio
     pytest-xdist
     pytest9_1CheckHook
