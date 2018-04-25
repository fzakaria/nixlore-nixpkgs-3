From: "mrkkrp" <markkarpov92@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pytaglib: set maintainers
Date: Wed, 25 Apr 2018 18:17:31 +0000
Message-ID: <39498.patch.60d6fcdbe1c0@nixpkgs.nixlore.dev>
In-Reply-To: <39498@nixpkgs.nixlore.dev>
References: <39498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39498/commits/60d6fcdbe1c023af36bfc739f3e891402c282488
X-GitHub-Login: mrkkrp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                      | 5 +++++
 pkgs/development/python-modules/pytaglib/default.nix | 1 +
 2 files changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 1178ebb536ec..e3c933c17c39 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2511,6 +2511,11 @@
     github = "fstamour";
     name = "Francis St-Amour";
   };
+  mrkkrp = {
+    email = "markkarpov92@gmail.com";
+    github = "mrkkrp";
+    name = "Mark Karpov";
+  };
   mrVanDalo = {
     email = "contact@ingolf-wagner.de";
     github = "mrVanDalo";
diff --git a/pkgs/development/python-modules/pytaglib/default.nix b/pkgs/development/python-modules/pytaglib/default.nix
index 9af24ae7ce3b..6674a89180af 100644
--- a/pkgs/development/python-modules/pytaglib/default.nix
+++ b/pkgs/development/python-modules/pytaglib/default.nix
@@ -28,5 +28,6 @@ buildPythonPackage rec {
     homepage = https://github.com/supermihi/pytaglib;
     description = "Python 2.x/3.x bindings for the Taglib audio metadata library";
     license = lib.licenses.gpl3;
+    maintainers = [ lib.maintainers.mrkkrp ];
   };
 }
