From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] python3Packages.mypy-boto3-imagebuilder: 1.44.3 -> 1.45.0
Date: Tue, 15 Dec 2026 10:10:20 +0000
Message-ID: <602713.patch.b511b07f16b2@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/b511b07f16b22bf3ed70b87debaee9ed7518a3d8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 378fd46f9676..5200b84386d8 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -610,8 +610,8 @@ in
       "sha256-+5bPKnl+E84jws4bncUtz0/gHDFr2oyQim9oPRer9I8=";
 
   mypy-boto3-imagebuilder =
-    buildMypyBoto3Package "imagebuilder" "1.44.3"
-      "sha256-CMRg9vJ+rlMXR+Da6nC+W69Qvu20Oq7oV0UT2vmCC6s=";
+    buildMypyBoto3Package "imagebuilder" "1.45.0"
+      "sha256-N1SS5wFb/Yleo87aAkQCSKRgdHcO75Y9AbgVm7V0m4E=";
 
   mypy-boto3-importexport =
     buildMypyBoto3Package "importexport" "1.44.0"
