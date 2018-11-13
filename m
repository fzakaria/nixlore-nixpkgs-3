From: "Ben Sima" <ben@bsima.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/20] pythonPackages.pgpy: Add meta info
Date: Tue, 13 Nov 2018 21:44:52 +0000
Message-ID: <50328.patch.23dd4d33d707@nixpkgs.nixlore.dev>
In-Reply-To: <50328@nixpkgs.nixlore.dev>
References: <50328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50328/commits/23dd4d33d7078dcd888633e06621d94fd57112bf
X-GitHub-Login: bsima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pgpy/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pgpy/default.nix b/pkgs/development/python-modules/pgpy/default.nix
index 3c8eb28501a4..4f870b86ab3f 100644
--- a/pkgs/development/python-modules/pgpy/default.nix
+++ b/pkgs/development/python-modules/pgpy/default.nix
@@ -27,5 +27,6 @@ buildPythonPackage rec {
       4880.
     '';
     license = licenses.bsd3;
+    maintainers = [ maintainers.bsima ];
   };
 }
