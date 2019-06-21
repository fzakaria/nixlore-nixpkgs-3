From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/23] pythonPackages.azure-cosmosdb-table: init at 1.0.5
Date: Fri, 21 Jun 2019 11:38:31 +0000
Message-ID: <63612.patch.1761a25e2266@nixpkgs.nixlore.dev>
In-Reply-To: <63612@nixpkgs.nixlore.dev>
References: <63612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63612/commits/1761a25e22669df889b14b4bd427b8cb4530003b
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/azure-cosmosdb-table/default.nix          | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/azure-cosmosdb-table/default.nix b/pkgs/development/python-modules/azure-cosmosdb-table/default.nix
index 345b4f51c4e9..509fdd47d192 100644
--- a/pkgs/development/python-modules/azure-cosmosdb-table/default.nix
+++ b/pkgs/development/python-modules/azure-cosmosdb-table/default.nix
@@ -7,7 +7,6 @@
 , dateutil
 , futures
 , requests
-, vcrpy
 }:
 
 buildAzureCosmosdbPythonPackage rec {
@@ -33,8 +32,8 @@ buildAzureCosmosdbPythonPackage rec {
   doCheck = false;
 
   meta = with lib; {
-    description = "This is the Microsoft Azure Log Analytics Client Library";
-    homepage = https://docs.microsoft.com/en-us/python/api/overview/azure/cosmosdb?view=azure-python;
+    description = "Microsoft Azure CosmosDB Table Client Library for Python";
+    homepage = "https://github.com/Azure/azure-cosmosdb-python";
     license = licenses.mit;
     maintainers = with maintainers; [ mwilsoninsight jonringer ];
   };
