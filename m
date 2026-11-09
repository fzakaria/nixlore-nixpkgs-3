From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] python3Packages.mcp: use logfire-sdk instead of logfire
Date: Mon, 09 Nov 2026 07:02:51 +0000
Message-ID: <585287.patch.d5d30789a545@nixpkgs.nixlore.dev>
In-Reply-To: <585287@nixpkgs.nixlore.dev>
References: <585287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585287/commits/d5d30789a54507c4781f2190d2fc38e62cdc6914
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini)
---
 pkgs/development/python-modules/mcp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mcp/default.nix b/pkgs/development/python-modules/mcp/default.nix
index 60a62f1c3797..e794653cb213 100644
--- a/pkgs/development/python-modules/mcp/default.nix
+++ b/pkgs/development/python-modules/mcp/default.nix
@@ -35,7 +35,7 @@
   dirty-equals,
   griffelib,
   inline-snapshot,
-  logfire,
+  logfire-sdk,
   opentelemetry-sdk,
   pytest-asyncio,
   pytest-examples,
@@ -98,7 +98,7 @@ buildPythonPackage (finalAttrs: {
     dirty-equals
     griffelib
     inline-snapshot
-    logfire
+    logfire-sdk
     opentelemetry-sdk
     pytest-asyncio
     pytest-xdist
