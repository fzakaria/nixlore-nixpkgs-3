From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.reinkpy: 2.261020.0 -> 2.240918.1
Date: Mon, 21 Dec 2026 07:12:15 +0000
Message-ID: <605366.patch.b5d7288e24d3@nixpkgs.nixlore.dev>
In-Reply-To: <605366@nixpkgs.nixlore.dev>
References: <605366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605366/commits/b5d7288e24d3d0f56857c98cf488b20f0a2bed86
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/reinkpy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/reinkpy/default.nix b/pkgs/development/python-modules/reinkpy/default.nix
index 6ee8bde36804..31eb8b005640 100644
--- a/pkgs/development/python-modules/reinkpy/default.nix
+++ b/pkgs/development/python-modules/reinkpy/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage {
   pname = "reinkpy";
-  version = "2.261020.0"; # The proper version would be 2.240918.1-unstable-2026-10-20 but then the package no longer compiles
+  version = "2.240918.1"; # The proper version would be 2.240918.1-unstable-2026-10-20 but then the package no longer compiles
   pyproject = true;
   disabled = pythonOlder "3.11";
 
