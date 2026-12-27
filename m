From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-html5lib: 1.1.11.20260518 -> 1.1.11.20261226
Date: Sun, 27 Dec 2026 23:01:49 +0000
Message-ID: <608262.patch.3decc068cb43@nixpkgs.nixlore.dev>
In-Reply-To: <608262@nixpkgs.nixlore.dev>
References: <608262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608262/commits/3decc068cb433354ad8e827272bd0ae6e5d1985a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-html5lib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-html5lib/default.nix b/pkgs/development/python-modules/types-html5lib/default.nix
index 9197b9b6ff2d..5449071e74fe 100644
--- a/pkgs/development/python-modules/types-html5lib/default.nix
+++ b/pkgs/development/python-modules/types-html5lib/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage rec {
   pname = "types-html5lib";
-  version = "1.1.11.20260518";
+  version = "1.1.11.20261226";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_html5lib";
     inherit version;
-    hash = "sha256-TzPAh8sRGdZcTIDspDI8K1Afnq+K+WFri3Mu1Njq6Po=";
+    hash = "sha256-nCI+uTyGjk6K5rkStOk4DEDeQG0ZGB7yOMc/HYoNUTw=";
   };
 
   build-system = [ setuptools ];
