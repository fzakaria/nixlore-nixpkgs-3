From: "Sarah Brofeldt" <sbrofeldt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.orderedset: Fix maintainers list
Date: Wed, 15 Aug 2018 07:47:14 +0000
Message-ID: <45054.patch.9d944bc241a8@nixpkgs.nixlore.dev>
In-Reply-To: <45054@nixpkgs.nixlore.dev>
References: <45054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45054/commits/9d944bc241a8fe534b283e818a75b96f2a1ca7a2
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/orderedset/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/orderedset/default.nix b/pkgs/development/python-modules/orderedset/default.nix
index 44a6a9e6b8d9..cae12478c03e 100644
--- a/pkgs/development/python-modules/orderedset/default.nix
+++ b/pkgs/development/python-modules/orderedset/default.nix
@@ -13,6 +13,6 @@ buildPythonPackage rec {
     description = "An Ordered Set implementation in Cython";
     homepage = https://pypi.python.org/pypi/orderedset;
     license = licenses.bsd3;
-    maintainers = maintainers.jtojnar;
+    maintainers = [ maintainers.jtojnar] ;
   };
 }
