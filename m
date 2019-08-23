From: "Taito Horiuchi" <taito.horiuchi@relexsolutions.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pythonPackages.robotframework-databaselibrary: add meta.maintainers: talkara
Date: Fri, 23 Aug 2019 12:38:10 +0000
Message-ID: <67339.patch.dc95f379f56f@nixpkgs.nixlore.dev>
In-Reply-To: <67339@nixpkgs.nixlore.dev>
References: <67339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67339/commits/dc95f379f56f966159995b37cd868131ad6dd4b9
X-GitHub-Login: talkara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/robotframework-databaselibrary/default.nix    | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/robotframework-databaselibrary/default.nix b/pkgs/development/python-modules/robotframework-databaselibrary/default.nix
index ad8c38756663..6af58312523e 100644
--- a/pkgs/development/python-modules/robotframework-databaselibrary/default.nix
+++ b/pkgs/development/python-modules/robotframework-databaselibrary/default.nix
@@ -22,6 +22,7 @@ buildPythonPackage rec {
     description = "Database Library contains utilities meant for Robot Framework";
     homepage = https://github.com/franz-see/Robotframework-Database-Library;
     license = licenses.asl20;
+    maintainers = with maintainers; [ talkara ];
   };
 
 }
