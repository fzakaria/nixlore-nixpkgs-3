From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.coinmetrics-api-client: 2026.9.2.14 -> 2026.12.4.15
Date: Thu, 29 Oct 2026 06:56:51 +0000
Message-ID: <580407.patch.2a9080175929@nixpkgs.nixlore.dev>
In-Reply-To: <580407@nixpkgs.nixlore.dev>
References: <580407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580407/commits/2a9080175929a0f4a7ccc5e543d11d9012adc862
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/coinmetrics-api-client/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/coinmetrics-api-client/default.nix b/pkgs/development/python-modules/coinmetrics-api-client/default.nix
index 155e704859b3..a807cddf3308 100644
--- a/pkgs/development/python-modules/coinmetrics-api-client/default.nix
+++ b/pkgs/development/python-modules/coinmetrics-api-client/default.nix
@@ -21,7 +21,7 @@
 
 buildPythonPackage rec {
   pname = "coinmetrics-api-client";
-  version = "2026.9.2.14";
+  version = "2026.12.4.15";
   pyproject = true;
 
   __darwinAllowLocalNetworking = true;
@@ -29,7 +29,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     inherit version;
     pname = "coinmetrics_api_client";
-    hash = "sha256-01qVVuV+Cc17ooGe51+367gFOTSxYhWDm9xnOKkMeho=";
+    hash = "sha256-H6jWuUsyi+yBhmCPW635V60sRSNVtw0Emz1GonEgZsc=";
   };
 
   pythonRelaxDeps = [
