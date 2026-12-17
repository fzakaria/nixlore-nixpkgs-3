From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.velbus-aio: 2026.11.4 -> 2026.12.2
Date: Thu, 17 Dec 2026 07:30:39 +0000
Message-ID: <603542.patch.9d601c7b0a1e@nixpkgs.nixlore.dev>
In-Reply-To: <603542@nixpkgs.nixlore.dev>
References: <603542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603542/commits/9d601c7b0a1ee64ff3c95fba8b6d583f0b7db58a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Cereal2nd/velbus-aio/compare/2026.11.4...2026.12.2

Changelog: https://github.com/Cereal2nd/velbus-aio/releases/tag/2026.12.2
---
 pkgs/development/python-modules/velbus-aio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/velbus-aio/default.nix b/pkgs/development/python-modules/velbus-aio/default.nix
index 116b10f06731..d9b479203d0b 100644
--- a/pkgs/development/python-modules/velbus-aio/default.nix
+++ b/pkgs/development/python-modules/velbus-aio/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "velbus-aio";
-  version = "2026.11.4";
+  version = "2026.12.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Cereal2nd";
     repo = "velbus-aio";
     tag = finalAttrs.version;
-    hash = "sha256-VHS9lBzmltx34mzj+ZFqNzh50gCqCTRBzq9nVLgkS+g=";
+    hash = "sha256-MRWFoMWjFZ74cAhB3xGE/5bICc4kwASpTIzloVKhcXI=";
     fetchSubmodules = true;
   };
 
