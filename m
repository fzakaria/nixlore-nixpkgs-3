From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.velbus-aio: 2026.12.2 -> 2026.12.4
Date: Thu, 31 Dec 2026 13:15:39 +0000
Message-ID: <609817.patch.04a738d9faa6@nixpkgs.nixlore.dev>
In-Reply-To: <609817@nixpkgs.nixlore.dev>
References: <609817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609817/commits/04a738d9faa6906cec83a4657c3c143a75b81c2c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Cereal2nd/velbus-aio/compare/2026.12.2...2026.12.4

Changelog: https://github.com/Cereal2nd/velbus-aio/releases/tag/2026.12.4
---
 pkgs/development/python-modules/velbus-aio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/velbus-aio/default.nix b/pkgs/development/python-modules/velbus-aio/default.nix
index d9b479203d0b..7405a400d930 100644
--- a/pkgs/development/python-modules/velbus-aio/default.nix
+++ b/pkgs/development/python-modules/velbus-aio/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "velbus-aio";
-  version = "2026.12.2";
+  version = "2026.12.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Cereal2nd";
     repo = "velbus-aio";
     tag = finalAttrs.version;
-    hash = "sha256-MRWFoMWjFZ74cAhB3xGE/5bICc4kwASpTIzloVKhcXI=";
+    hash = "sha256-FfvO9Eqf50cj52wKsV0+eCiUD01eRa7qCdJ3s/rBsrY=";
     fetchSubmodules = true;
   };
 
