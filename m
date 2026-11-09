From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] python3Packages.mcp: use logfire-sdk instead of logfire
Date: Mon, 09 Nov 2026 07:02:51 +0000
Message-ID: <585287.patch.3fe3c4af49f9@nixpkgs.nixlore.dev>
In-Reply-To: <585287@nixpkgs.nixlore.dev>
References: <585287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585287/commits/3fe3c4af49f9b38e97302c35e0d10f907dc4147d
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini)
---
 pkgs/development/python-modules/mcp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mcp/default.nix b/pkgs/development/python-modules/mcp/default.nix
index af388c925663..44d6b9cd801c 100644
--- a/pkgs/development/python-modules/mcp/default.nix
+++ b/pkgs/development/python-modules/mcp/default.nix
@@ -35,7 +35,7 @@
   dirty-equals,
   griffelib,
   inline-snapshot,
-  logfire,
+  logfire-sdk,
   pytest-asyncio,
   pytest-examples,
   pytest-xdist,
@@ -97,7 +97,7 @@ buildPythonPackage (finalAttrs: {
     dirty-equals
     griffelib
     inline-snapshot
-    logfire
+    logfire-sdk
     pytest-asyncio
     pytest-xdist
     pytest9_1CheckHook
