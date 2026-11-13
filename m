From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-auditlog: 3.4.1 -> 3.4.3
Date: Fri, 13 Nov 2026 00:38:43 +0000
Message-ID: <587447.patch.f5c712d101f6@nixpkgs.nixlore.dev>
In-Reply-To: <587447@nixpkgs.nixlore.dev>
References: <587447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587447/commits/f5c712d101f65aeffe2148b621c6521e72ff720b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-auditlog/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-auditlog/default.nix b/pkgs/development/python-modules/django-auditlog/default.nix
index 5a7881e0a02b..70b15988aa66 100644
--- a/pkgs/development/python-modules/django-auditlog/default.nix
+++ b/pkgs/development/python-modules/django-auditlog/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "django-auditlog";
-  version = "3.4.1";
+  version = "3.4.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "django-commons";
     repo = "django-auditlog";
     tag = "v${version}";
-    hash = "sha256-/IOzMGRR8EP/AGP7fcqwP4GeSKXPwE6NF6AZmiF1+lA=";
+    hash = "sha256-SjsxYbXp2RoGx8d43Nqv1VQBNv4stj8wonL2jv/hYV4=";
   };
 
   build-system = [
