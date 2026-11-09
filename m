From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] python3Packages.fastapi: use logfire-sdk instead of logfire
Date: Mon, 09 Nov 2026 07:02:50 +0000
Message-ID: <585287.patch.edd1a38e220a@nixpkgs.nixlore.dev>
In-Reply-To: <585287@nixpkgs.nixlore.dev>
References: <585287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585287/commits/edd1a38e220a6472c2b04ee80bb5605b7cd68417
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini)
---
 pkgs/development/python-modules/fastapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastapi/default.nix b/pkgs/development/python-modules/fastapi/default.nix
index e04369c306e4..fd8097a90614 100644
--- a/pkgs/development/python-modules/fastapi/default.nix
+++ b/pkgs/development/python-modules/fastapi/default.nix
@@ -21,7 +21,7 @@
   flask,
   gitMinimal,
   inline-snapshot,
-  logfire,
+  logfire-sdk,
   pwdlib,
   pyjwt,
   pytest-xdist,
@@ -120,7 +120,7 @@ buildPythonPackage (finalAttrs: {
     flask
     gitMinimal
     inline-snapshot
-    logfire
+    logfire-sdk
     pwdlib
     pyjwt
     pytestCheckHook
