From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-debug-toolbar: 8.0.0 -> 9.0.0
Date: Wed, 16 Dec 2026 06:20:03 +0000
Message-ID: <603076.patch.e642bdf19518@nixpkgs.nixlore.dev>
In-Reply-To: <603076@nixpkgs.nixlore.dev>
References: <603076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603076/commits/e642bdf195180ef4db99cfb8ebc5690fedc56a40
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-debug-toolbar/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-debug-toolbar/default.nix b/pkgs/development/python-modules/django-debug-toolbar/default.nix
index 8f8bb77efe9b..9d4395933f80 100644
--- a/pkgs/development/python-modules/django-debug-toolbar/default.nix
+++ b/pkgs/development/python-modules/django-debug-toolbar/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "django-debug-toolbar";
-  version = "8.0.0";
+  version = "9.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "django-commons";
     repo = "django-debug-toolbar";
     tag = version;
-    hash = "sha256-OwMul+wGKLU9LwybsCtqV51lp/CQvexP0TWJSg8E3iQ=";
+    hash = "sha256-aw0fXXPDIL1a4UAG1mtAqCmn3WZoQAKIzv1DYkmEWfw=";
   };
 
   postPatch = ''
