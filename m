From: "Christopher Rosset" <chris@rosset.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update default.nix
Date: Sat, 23 Sep 2017 17:26:52 +0000
Message-ID: <29710.patch.bcdd51a10bd0@nixpkgs.nixlore.dev>
In-Reply-To: <29710@nixpkgs.nixlore.dev>
References: <29710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29710/commits/bcdd51a10bd0172221eb526f6c777a2f8d591888
X-GitHub-Login: chrisrosset
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ephem/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ephem/default.nix b/pkgs/development/python-modules/ephem/default.nix
index 30d356414b6d..76a2ae88d1cf 100644
--- a/pkgs/development/python-modules/ephem/default.nix
+++ b/pkgs/development/python-modules/ephem/default.nix
@@ -19,6 +19,6 @@ buildPythonPackage rec {
     description = "Compute positions of the planets and stars";
     homepage = https://pypi.python.org/pypi/ephem/;
     license = licenses.lgpl3;
-    maintainers = with stdenv.lib.maintainers; [ chrisrosset ];
+    maintainers = with maintainers; [ chrisrosset ];
   };
 }
