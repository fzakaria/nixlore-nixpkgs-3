From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove xnaveira
Date: Mon, 14 Dec 2026 22:33:42 +0000
Message-ID: <602523.patch.4cbc14dfbb0a@nixpkgs.nixlore.dev>
In-Reply-To: <602523@nixpkgs.nixlore.dev>
References: <602523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602523/commits/4cbc14dfbb0ac6756308f152dd6c806bf14be1a3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not an org member, and apparently inactive.

(cherry picked from commit 71d69af6b2d922a2a42e55b78193864287d18848)
---
 maintainers/maintainer-list.nix                        | 6 ------
 pkgs/development/python-modules/junos-eznc/default.nix | 2 +-
 pkgs/development/python-modules/ncclient/default.nix   | 2 +-
 pkgs/development/python-modules/scp/default.nix        | 2 +-
 4 files changed, 3 insertions(+), 9 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index fe6196911654..53f77cf69387 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -30361,12 +30361,6 @@
     githubId = 63904972;
     email = "lemmeq9+nixos@gmail.com";
   };
-  xnaveira = {
-    email = "xnaveira@gmail.com";
-    github = "xnaveira";
-    githubId = 2534411;
-    name = "Xavier Naveira";
-  };
   xnwdd = {
     email = "nwdd+nixos@no.team";
     github = "xNWDD";
diff --git a/pkgs/development/python-modules/junos-eznc/default.nix b/pkgs/development/python-modules/junos-eznc/default.nix
index d440d15fd188..409a1565eb95 100644
--- a/pkgs/development/python-modules/junos-eznc/default.nix
+++ b/pkgs/development/python-modules/junos-eznc/default.nix
@@ -79,6 +79,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/Juniper/py-junos-eznc";
     changelog = "https://github.com/Juniper/py-junos-eznc/releases/tag/${src.tag}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ xnaveira ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/ncclient/default.nix b/pkgs/development/python-modules/ncclient/default.nix
index 1b947ee117cd..6537e3f3fdd8 100644
--- a/pkgs/development/python-modules/ncclient/default.nix
+++ b/pkgs/development/python-modules/ncclient/default.nix
@@ -48,6 +48,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/ncclient/ncclient";
     changelog = "https://github.com/ncclient/ncclient/releases/tag/${src.tag}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ xnaveira ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/scp/default.nix b/pkgs/development/python-modules/scp/default.nix
index fb448a5b17ba..dd73f111f1f3 100644
--- a/pkgs/development/python-modules/scp/default.nix
+++ b/pkgs/development/python-modules/scp/default.nix
@@ -31,6 +31,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/jbardin/scp.py";
     description = "SCP module for paramiko";
     license = lib.licenses.lgpl21Only;
-    maintainers = with lib.maintainers; [ xnaveira ];
+    maintainers = [ ];
   };
 }
