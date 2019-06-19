From: "BadDecisionsAlex" <alex.ameen.tx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.django-crispy-forms: add maintainer
Date: Wed, 19 Jun 2019 06:51:58 +0000
Message-ID: <63502.patch.fe2d76f7f5e9@nixpkgs.nixlore.dev>
In-Reply-To: <63502@nixpkgs.nixlore.dev>
References: <63502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63502/commits/fe2d76f7f5e9069747a8cbc6ff4247c8ffa22206
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                              | 5 +++++
 .../python-modules/django-crispy-forms/default.nix           | 1 +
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
diff --git a/pkgs/development/python-modules/django-crispy-forms/default.nix b/pkgs/development/python-modules/django-crispy-forms/default.nix
index ab09569d44e6..e865e9e0cb3c 100644
--- a/pkgs/development/python-modules/django-crispy-forms/default.nix
+++ b/pkgs/development/python-modules/django-crispy-forms/default.nix
@@ -18,6 +18,7 @@ buildPythonPackage rec {
     homepage = "http://github.com/maraujop/django-crispy-forms";
     license = licenses.mit;
     description = "Best way to have Django DRY forms";
+    maintainers = with maintainers; [ BadDecisionsAlex ];
   };
 
 }
