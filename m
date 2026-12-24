From: "Sam Estep" <sam@samestep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glances: 5.0.0.1 -> 5.0.1
Date: Thu, 24 Dec 2026 19:37:37 +0000
Message-ID: <607005.patch.bc0f05b87315@nixpkgs.nixlore.dev>
In-Reply-To: <607005@nixpkgs.nixlore.dev>
References: <607005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607005/commits/bc0f05b87315a41c2c83b732d9e0dc724f72a963
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex:gpt-6.3-astra
---
 pkgs/by-name/gl/glances/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gl/glances/package.nix b/pkgs/by-name/gl/glances/package.nix
index f46849ac8510..7fa505ec4117 100644
--- a/pkgs/by-name/gl/glances/package.nix
+++ b/pkgs/by-name/gl/glances/package.nix
@@ -11,7 +11,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "glances";
-  version = "5.0.0.1";
+  version = "5.0.1";
   pyproject = true;
 
   disabled = python3Packages.isPyPy || python3Packages.pythonOlder "3.11";
@@ -20,7 +20,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "nicolargo";
     repo = "glances";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QmfOwV5IQzHPTbb6RsbNfuYEBVxflxZ0XccTwJ8U9Rs=";
+    hash = "sha256-sqKlkHtNzWxDQjP3xQVsA+DeDl8MxzzkC9TQZ+xgbmE=";
   };
 
   build-system = with python3Packages; [ setuptools ];
