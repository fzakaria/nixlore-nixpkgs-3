From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] python3Packages.fastapi: use logfire-sdk instead of logfire
Date: Mon, 09 Nov 2026 07:02:50 +0000
Message-ID: <585287.patch.5a8667aec127@nixpkgs.nixlore.dev>
In-Reply-To: <585287@nixpkgs.nixlore.dev>
References: <585287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585287/commits/5a8667aec1272956947c9f603e259b9c5c8ca9d6
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini)
---
 pkgs/development/python-modules/fastapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastapi/default.nix b/pkgs/development/python-modules/fastapi/default.nix
index 6d713a3481d4..898a6fffd2fa 100644
--- a/pkgs/development/python-modules/fastapi/default.nix
+++ b/pkgs/development/python-modules/fastapi/default.nix
@@ -21,7 +21,7 @@
   flask,
   httpx2,
   inline-snapshot,
-  logfire,
+  logfire-sdk,
   pwdlib,
   pyjwt,
   pytest-xdist,
@@ -134,7 +134,7 @@ buildPythonPackage (finalAttrs: {
     gitMinimal
     httpx2
     inline-snapshot
-    logfire
+    logfire-sdk
     pwdlib
     pyjwt
     pytestCheckHook
