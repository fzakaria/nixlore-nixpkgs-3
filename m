From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-mock: 5.2.0.20261122 -> 5.2.0.20261226
Date: Mon, 28 Dec 2026 02:56:44 +0000
Message-ID: <608316.patch.8392d34cfadd@nixpkgs.nixlore.dev>
In-Reply-To: <608316@nixpkgs.nixlore.dev>
References: <608316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608316/commits/8392d34cfadd7a0cced1b067a950fd2b0779de09
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-mock/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-mock/default.nix b/pkgs/development/python-modules/types-mock/default.nix
index 1fba76dccea1..0d65c1556c71 100644
--- a/pkgs/development/python-modules/types-mock/default.nix
+++ b/pkgs/development/python-modules/types-mock/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage rec {
   pname = "types-mock";
-  version = "5.2.0.20261122";
+  version = "5.2.0.20261226";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_mock";
     inherit version;
-    hash = "sha256-wgpRwUMYFES19BXQZI3od04KsKwhfELcnPTGym8RMz0=";
+    hash = "sha256-PtmHLmZCI65XPXVnDcLVtqssq94NitMYNkoQgL9Ob38=";
   };
 
   build-system = [ setuptools ];
