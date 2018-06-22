From: "Assassinkin" <iuns@outlook.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.sklearn-deap: dropping a comment
Date: Fri, 22 Jun 2018 13:39:02 +0000
Message-ID: <42372.patch.c5e91939942a@nixpkgs.nixlore.dev>
In-Reply-To: <42372@nixpkgs.nixlore.dev>
References: <42372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42372/commits/c5e91939942a26164ee9ce07719b5d9a7cbbe63b
X-GitHub-Login: PsyanticY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sklearn-deap/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/sklearn-deap/default.nix b/pkgs/development/python-modules/sklearn-deap/default.nix
index 2c40ce4c2fc3..190692c43627 100644
--- a/pkgs/development/python-modules/sklearn-deap/default.nix
+++ b/pkgs/development/python-modules/sklearn-deap/default.nix
@@ -14,7 +14,6 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ numpy scipy deap scikitlearn ];
 
-  #doCheck = false;
   checkPhase = ''
     ${python.interpreter} test.py
   '';
