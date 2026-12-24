From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiogram: pin to pytest 9.1
Date: Thu, 24 Dec 2026 10:37:13 +0000
Message-ID: <606846.patch.7314210751c4@nixpkgs.nixlore.dev>
In-Reply-To: <606846@nixpkgs.nixlore.dev>
References: <606846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606846/commits/7314210751c49c6422840fcc563598aaf3e2889d
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiogram/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiogram/default.nix b/pkgs/development/python-modules/aiogram/default.nix
index 6c3c13eb5e4f..678ff78dd24c 100644
--- a/pkgs/development/python-modules/aiogram/default.nix
+++ b/pkgs/development/python-modules/aiogram/default.nix
@@ -20,7 +20,7 @@
   pytest-aiohttp,
   pytest-asyncio,
   pytest-lazy-fixture,
-  pytestCheckHook,
+  pytest9_1CheckHook,
   pytz,
   redis,
   uvloop,
@@ -71,7 +71,7 @@ buildPythonPackage (finalAttrs: {
     pytest-aiohttp
     pytest-asyncio
     pytest-lazy-fixture
-    pytestCheckHook
+    pytest9_1CheckHook
     pytz
   ]
   ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
