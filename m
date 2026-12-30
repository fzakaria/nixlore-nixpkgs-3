From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.validobj: 1.6 -> 2.0
Date: Wed, 30 Dec 2026 01:36:25 +0000
Message-ID: <609233.patch.a11af7d14cd1@nixpkgs.nixlore.dev>
In-Reply-To: <609233@nixpkgs.nixlore.dev>
References: <609233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609233/commits/a11af7d14cd1b826c75c3723365697f9380007d0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/validobj/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/validobj/default.nix b/pkgs/development/python-modules/validobj/default.nix
index 360e6270b2d2..7ff25d4a79d3 100644
--- a/pkgs/development/python-modules/validobj/default.nix
+++ b/pkgs/development/python-modules/validobj/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage rec {
   pname = "validobj";
-  version = "1.6";
+  version = "2.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-dXUvInNYkl10zdGQhJ6h1JqCNlZ+VsvwnEMb2xj6qOA=";
+    hash = "sha256-xmaQ7WrI0RWpzQxh7sa4CcveIa+NjWi6vMDtnot3ww0=";
   };
 
   build-system = [ flit-core ];
