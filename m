From: "Sergey Silaev" <hello@8am.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python3Packages.django-modern-rest: 0.16.0 -> 0.17.0
Date: Wed, 25 Mar 2026 11:51:13 +0000
Message-ID: <503348.patch.730bbe33b6b2@nixpkgs.nixlore.dev>
In-Reply-To: <503348@nixpkgs.nixlore.dev>
References: <503348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503348/commits/730bbe33b6b261e1e1fd426ebfb9f3e791b3366f
X-GitHub-Login: sesav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260325115113.e20Mb3aFcYLPyO-_mN8XmoYHgNxd4tIidtkwaRuEDw0@z>

https://github.com/wemake-services/django-modern-rest/releases/tag/0.17.0

Assisted-by: OpenCode (OpenAI GPT-6.1 Sol)
---
 .../development/python-modules/django-modern-rest/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-modern-rest/default.nix b/pkgs/development/python-modules/django-modern-rest/default.nix
index 4341f5d6fd89..3e36db5d34a1 100644
--- a/pkgs/development/python-modules/django-modern-rest/default.nix
+++ b/pkgs/development/python-modules/django-modern-rest/default.nix
@@ -48,7 +48,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "django-modern-rest";
-  version = "0.16.0";
+  version = "0.17.0";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -57,7 +57,7 @@ buildPythonPackage (finalAttrs: {
     owner = "wemake-services";
     repo = "django-modern-rest";
     tag = finalAttrs.version;
-    hash = "sha256-MmN1eX6to6hqUgafJHPRC0gUXdDJBYcWDogSsA/3WJ4=";
+    hash = "sha256-7FaD9gvWE4OWaJq8m8DIVk6I49a6jDjoF5CUjRCyZdA=";
   };
 
   postPatch = ''
