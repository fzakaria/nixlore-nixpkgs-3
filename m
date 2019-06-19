From: "BadDecisionsAlex" <alex.ameen.tx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.ez_setup: added maintainer.
Date: Wed, 19 Jun 2019 07:48:23 +0000
Message-ID: <63508.patch.a63fb695a12a@nixpkgs.nixlore.dev>
In-Reply-To: <63508@nixpkgs.nixlore.dev>
References: <63508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63508/commits/a63fb695a12a0ec6c18320d74f9f91ebbecbd7cd
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                      | 5 +++++
 pkgs/development/python-modules/ez_setup/default.nix | 1 +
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
diff --git a/pkgs/development/python-modules/ez_setup/default.nix b/pkgs/development/python-modules/ez_setup/default.nix
index f49d7468de2b..bc04e109b2c7 100644
--- a/pkgs/development/python-modules/ez_setup/default.nix
+++ b/pkgs/development/python-modules/ez_setup/default.nix
@@ -18,6 +18,7 @@ buildPythonPackage rec {
     homepage = "https://github.com/ActiveState/ez_setup";
     license = licenses.psfl;
     description = "Yet another Python setup tool.";
+    maintainers = with maintainers; [ BadDecisionsAlex ];
   };
 
 }
