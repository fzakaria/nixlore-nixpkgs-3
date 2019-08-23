From: "Lucio Delelis" <ldelelis@est.frba.utn.edu.ar>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pythonPackages.pyfcm: adds ldelelis as package maintainer
Date: Fri, 23 Aug 2019 03:07:05 +0000
Message-ID: <67321.patch.5d770e95efa4@nixpkgs.nixlore.dev>
In-Reply-To: <67321@nixpkgs.nixlore.dev>
References: <67321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67321/commits/5d770e95efa48b1695294f2274e0513de01953c8
X-GitHub-Login: ldelelis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                   | 6 ++++++
 pkgs/development/python-modules/pyfcm/default.nix | 1 +
 2 files changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3e46cd3893e7..65a433e0861f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3426,6 +3426,12 @@
     githubId = 32152;
     name = "Luka Blaskovic";
   };
+  ldelelis = {
+    email = "ldelelis@est.frba.utn.edu.ar";
+    github = "ldelelis";
+    githubId = 20250323;
+    name = "Lucio Delelis";
+  };
   ldesgoui = {
     email = "ldesgoui@gmail.com";
     github = "ldesgoui";
diff --git a/pkgs/development/python-modules/pyfcm/default.nix b/pkgs/development/python-modules/pyfcm/default.nix
index a12d28a1183d..22afc793cde9 100644
--- a/pkgs/development/python-modules/pyfcm/default.nix
+++ b/pkgs/development/python-modules/pyfcm/default.nix
@@ -24,5 +24,6 @@ buildPythonPackage rec {
     description = "Python client for FCM - Firebase Cloud Messaging (Android, iOS and Web)";
     homepage = "https://github.com/olucurious/pyfcm";
     license = licenses.mit;
+    maintainers = with maintainers; [ ldelelis ];
   };
 }
