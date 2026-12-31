From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.websocket-client: 1.9.2 -> 1.10.0
Date: Thu, 31 Dec 2026 02:49:33 +0000
Message-ID: <609688.patch.c57eb7ea98df@nixpkgs.nixlore.dev>
In-Reply-To: <609688@nixpkgs.nixlore.dev>
References: <609688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609688/commits/c57eb7ea98df4b97da2a8a72f79f4320eb8f6d56
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/websocket-client/websocket-client/compare/v1.9.2...v1.10.0

Changelog: https://github.com/websocket-client/websocket-client/blob/v1.10.0/ChangeLog
---
 pkgs/development/python-modules/websocket-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/websocket-client/default.nix b/pkgs/development/python-modules/websocket-client/default.nix
index e06345dadb3a..116d19289265 100644
--- a/pkgs/development/python-modules/websocket-client/default.nix
+++ b/pkgs/development/python-modules/websocket-client/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "websocket-client";
-  version = "1.9.2";
+  version = "1.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "websocket-client";
     repo = "websocket-client";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yqB+8PdMDixKYegLiaU/fYbYmpOcnvH/CFEYZTG9gUQ=";
+    hash = "sha256-x/FZK91NuxXWhiDAMBJbhbWWi9sJcBIlZGpAqFt0gEY=";
   };
 
   build-system = [ setuptools ];
