From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytango: 10.3.2 -> 10.3.3
Date: Wed, 16 Dec 2026 17:29:45 +0000
Message-ID: <603289.patch.81b394d3429d@nixpkgs.nixlore.dev>
In-Reply-To: <603289@nixpkgs.nixlore.dev>
References: <603289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603289/commits/81b394d3429d58de5950b2a5c073ee1a7372687d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
