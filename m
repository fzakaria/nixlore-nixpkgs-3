From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.xknx: 4.1.1 -> 4.2.0
Date: Tue, 29 Dec 2026 21:47:15 +0000
Message-ID: <609145.patch.bd5a2caf75b4@nixpkgs.nixlore.dev>
In-Reply-To: <609145@nixpkgs.nixlore.dev>
References: <609145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609145/commits/bd5a2caf75b463c47c50a24cfb81bc8d08e11e65
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/XKNX/xknx/compare/4.1.1...4.2.0

Changelog: https://github.com/XKNX/xknx/releases/tag/4.2.0
---
 pkgs/development/python-modules/xknx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/xknx/default.nix b/pkgs/development/python-modules/xknx/default.nix
index 19c9a8e1760a..ee8501b62488 100644
--- a/pkgs/development/python-modules/xknx/default.nix
+++ b/pkgs/development/python-modules/xknx/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "xknx";
-  version = "4.1.1";
+  version = "4.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "XKNX";
     repo = "xknx";
     tag = finalAttrs.version;
-    hash = "sha256-j/uOJlk7UdffabHbhLwRSE9VwpHDZ2gA4SCum3w3ZNU=";
+    hash = "sha256-0JHKMqJq+nDoRi8uapsO/t8MQHJSfb7NIMhbAJGqMqA=";
   };
 
   build-system = [ setuptools ];
