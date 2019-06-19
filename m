From: "BadDecisionsAlex" <alex.ameen.tx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.hiredis-py: added maintainer.
Date: Wed, 19 Jun 2019 07:52:08 +0000
Message-ID: <63509.patch.c004ea685ac9@nixpkgs.nixlore.dev>
In-Reply-To: <63509@nixpkgs.nixlore.dev>
References: <63509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63509/commits/c004ea685ac945aade120a0c582bd7dbeec5fa5e
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                        | 5 +++++
 pkgs/development/python-modules/hiredis-py/default.nix | 1 +
 2 files changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d9508ed7337e..2d396dd69cab 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1985,6 +1985,11 @@
     github = "gridaphobe";
     name = "Eric Seidel";
   };
+  BadDecisionsAlex = {
+    email = "Alex.Ameen.TX@gmail.com";
+    github = "BadDecisionsAlex";
+    name = "Alex Ameen";
+  };
   guibert = {
     email = "david.guibert@gmail.com";
     github = "dguibert";
diff --git a/pkgs/development/python-modules/hiredis-py/default.nix b/pkgs/development/python-modules/hiredis-py/default.nix
index ccb00706fec9..661e7c7adacb 100644
--- a/pkgs/development/python-modules/hiredis-py/default.nix
+++ b/pkgs/development/python-modules/hiredis-py/default.nix
@@ -18,6 +18,7 @@ buildPythonPackage {
     homepage = "http://github.com/redis/hiredis-py";
     license = licenses.bsdOriginal;
     description = "Python extension that wraps protocol parsing code in hiredis. It primarily speeds up parsing of multi bulk replies.";
+    maintainers = with maintainers; [ BadDecisionsAlex ];
   };
 
 }
