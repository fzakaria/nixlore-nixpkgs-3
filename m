From: "Daniel Vianna" <dmlvianna@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/25] Update pkgs/development/python-modules/pytest-testmon/default.nix
Date: Wed, 12 Jun 2019 02:04:52 +0000
Message-ID: <63007.patch.f8ddd8b932f6@nixpkgs.nixlore.dev>
In-Reply-To: <63007@nixpkgs.nixlore.dev>
References: <63007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63007/commits/f8ddd8b932f60e3c450588b538954e17e8946648
X-GitHub-Login: pasunboneleve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: worldofpeace <worldofpeace@protonmail.ch>
---
 pkgs/development/python-modules/pytest-testmon/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytest-testmon/default.nix b/pkgs/development/python-modules/pytest-testmon/default.nix
index 5ad79da5ac88..3e1909af3bf3 100644
--- a/pkgs/development/python-modules/pytest-testmon/default.nix
+++ b/pkgs/development/python-modules/pytest-testmon/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     sha256 = "df00594e55f8f8f826e0e345dc23863ebac066eb749f8229c515a0373669c5bb";
   };
 
-  buildInputs = [ pytest ];
+  checkInputs = [ pytest ];
   propagatedBuildInputs = [ coverage ];
   checkInputs = [ pytest ];
   checkPhase = ''
