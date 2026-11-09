From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python3Packages.codecarbon: use logfire-sdk instead of logfire
Date: Mon, 09 Nov 2026 07:02:52 +0000
Message-ID: <585287.patch.36c4aed65e57@nixpkgs.nixlore.dev>
In-Reply-To: <585287@nixpkgs.nixlore.dev>
References: <585287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585287/commits/36c4aed65e570060502374b242b626b28e921ac1
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini)
---
 pkgs/development/python-modules/codecarbon/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/codecarbon/default.nix b/pkgs/development/python-modules/codecarbon/default.nix
index 3817a47be147..fcdd1926cdf8 100644
--- a/pkgs/development/python-modules/codecarbon/default.nix
+++ b/pkgs/development/python-modules/codecarbon/default.nix
@@ -37,7 +37,7 @@
   fastapi-pagination,
   httpx,
   jwt,
-  logfire,
+  logfire-sdk,
   psycopg2,
   pydantic-settings,
   pytestCheckHook,
@@ -107,7 +107,7 @@ buildPythonPackage (finalAttrs: {
     fastapi-pagination
     httpx
     jwt
-    logfire
+    logfire-sdk
     psycopg2
     pydantic-settings
     pytestCheckHook
