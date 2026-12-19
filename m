From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytango: 10.3.2 -> 10.3.3
Date: Sat, 19 Dec 2026 05:49:38 +0000
Message-ID: <604529.patch.f3c990aae8ef@nixpkgs.nixlore.dev>
In-Reply-To: <604529@nixpkgs.nixlore.dev>
References: <604529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604529/commits/f3c990aae8ef5e2cd8b86a121bd92790c01f825a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 81b394d3429d58de5950b2a5c073ee1a7372687d)
---
 pkgs/development/python-modules/pytango/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytango/default.nix b/pkgs/development/python-modules/pytango/default.nix
index 422e5c71f018..c6ea8387c450 100644
--- a/pkgs/development/python-modules/pytango/default.nix
+++ b/pkgs/development/python-modules/pytango/default.nix
@@ -26,12 +26,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pytango";
-  version = "10.3.2";
+  version = "10.3.3";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-hKteM3DTJfQRt8bt+N566A2zsXA7wpE7GSipkhIJShM=";
+    hash = "sha256-XRohA/G2bLJboX631YP3/JZSOff64XIC14RJ06IiCt8=";
   };
 
   dontUseCmakeConfigure = true;
