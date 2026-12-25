From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-mysqlclient: 2.3.0.20261122 -> 2.3.0.20261220
Date: Fri, 25 Dec 2026 17:04:49 +0000
Message-ID: <607303.patch.b351baa77ba7@nixpkgs.nixlore.dev>
In-Reply-To: <607303@nixpkgs.nixlore.dev>
References: <607303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607303/commits/b351baa77ba722d82368f9262a396cc39b43be20
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-mysqlclient/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-mysqlclient/default.nix b/pkgs/development/python-modules/types-mysqlclient/default.nix
index 52ec103bd1ae..26671d95ca52 100644
--- a/pkgs/development/python-modules/types-mysqlclient/default.nix
+++ b/pkgs/development/python-modules/types-mysqlclient/default.nix
@@ -5,7 +5,7 @@
   setuptools,
 }:
 let
-  version = "2.3.0.20261122";
+  version = "2.3.0.20261220";
 in
 buildPythonPackage {
   inherit version;
@@ -15,7 +15,7 @@ buildPythonPackage {
   src = fetchPypi {
     inherit version;
     pname = "types_mysqlclient";
-    hash = "sha256-dVW2jTtpEXiAIsQQPcikD7qSZ/Dg8TDr7MKzgm5l1T8=";
+    hash = "sha256-9BMrVYdKR2jFOe/fLMc1Vh3+H6c7swgLL89bZFNUiHM=";
   };
 
   build-system = [ setuptools ];
