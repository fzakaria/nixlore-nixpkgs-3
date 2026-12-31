From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-tabulate: 0.10.0.20261217 -> 0.10.0.20261223
Date: Thu, 31 Dec 2026 23:19:51 +0000
Message-ID: <609978.patch.e057b221723c@nixpkgs.nixlore.dev>
In-Reply-To: <609978@nixpkgs.nixlore.dev>
References: <609978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609978/commits/e057b221723c1f7abba2637671e28b694ea95f1f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-tabulate/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-tabulate/default.nix b/pkgs/development/python-modules/types-tabulate/default.nix
index d99ce378f345..e1b8584f5137 100644
--- a/pkgs/development/python-modules/types-tabulate/default.nix
+++ b/pkgs/development/python-modules/types-tabulate/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "types-tabulate";
-  version = "0.10.0.20261217";
+  version = "0.10.0.20261223";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_tabulate";
     inherit (finalAttrs) version;
-    hash = "sha256-aW1qWwWfsKIgNYVWhHt6Rgv8cJYmUteBePIuLLdRsws=";
+    hash = "sha256-2YrdwxXaVYtE43JLZc2n1fmcS9NwAd4cgxRJ9eTbEzY=";
   };
 
   build-system = [ setuptools ];
