From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.purepng: add self as maintainer
Date: Thu, 02 May 2019 22:40:05 +0000
Message-ID: <60813.patch.b86fe70cd0eb@nixpkgs.nixlore.dev>
In-Reply-To: <60813@nixpkgs.nixlore.dev>
References: <60813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60813/commits/b86fe70cd0eb1c20654e0381125f945be0d8c605
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like I've had more contact with this package than anyone...
---
 pkgs/development/python-modules/purepng/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/purepng/default.nix b/pkgs/development/python-modules/purepng/default.nix
index cecd7cc576d9..ece893874939 100644
--- a/pkgs/development/python-modules/purepng/default.nix
+++ b/pkgs/development/python-modules/purepng/default.nix
@@ -42,6 +42,7 @@ buildPythonPackage rec {
     description = "Pure Python library for PNG image encoding/decoding";
     homepage    = https://github.com/scondo/purepng;
     license     = licenses.mit;
+    maintainers = with maintainers; [ ris ];
   };
 
 }
