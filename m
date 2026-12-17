From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] python3Packages.alibabacloud-credentials: 1.0.12 -> 1.0.13
Date: Thu, 17 Dec 2026 08:16:04 +0000
Message-ID: <603568.patch.f2ffb28d1258@nixpkgs.nixlore.dev>
In-Reply-To: <603568@nixpkgs.nixlore.dev>
References: <603568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603568/commits/f2ffb28d12586289dc42d77f185c959ab3ee004c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/aliyun/credentials-python/releases/tag/v1.0.13
---
 .../python-modules/alibabacloud-credentials/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-credentials/default.nix b/pkgs/development/python-modules/alibabacloud-credentials/default.nix
index 22a18a9fae3a..2444c0a2be8e 100644
--- a/pkgs/development/python-modules/alibabacloud-credentials/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-credentials/default.nix
@@ -11,13 +11,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-credentials";
-  version = "1.0.12";
+  version = "1.0.13";
   pyproject = true;
 
   src = fetchPypi {
     pname = "alibabacloud_credentials";
     inherit (finalAttrs) version;
-    hash = "sha256-h9pB6j/7FGtE2ZnGLBYMK5awwwJ1rjUgW83+eboMQRk=";
+    hash = "sha256-Cco7KQLOE5qu56yVuRNJDLZK7Tm2OehvXwILzp3pJpo=";
   };
 
   pythonRelaxDeps = [ "aiofiles" ];
