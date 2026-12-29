From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glitchtip.django-allauth-async: 65.19.1.1 -> 65.23.0.1
Date: Tue, 29 Dec 2026 00:39:47 +0000
Message-ID: <608750.patch.89fc11a78f98@nixpkgs.nixlore.dev>
In-Reply-To: <608750@nixpkgs.nixlore.dev>
References: <608750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608750/commits/89fc11a78f98a5003113a38f0e13a0ea5697cd61
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glitchtip/django-allauth-async.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gl/glitchtip/django-allauth-async.nix b/pkgs/by-name/gl/glitchtip/django-allauth-async.nix
index 72815eaffcd8..99f706c6a450 100644
--- a/pkgs/by-name/gl/glitchtip/django-allauth-async.nix
+++ b/pkgs/by-name/gl/glitchtip/django-allauth-async.nix
@@ -38,14 +38,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "django-allauth-async";
-  version = "65.19.1.1";
+  version = "65.23.0.1";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "glitchtip";
     repo = "django-allauth-async";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KLD1FHR4bhwtW28pid+9K+VOsTxvHyXNQ3UFIjdkJag=";
+    hash = "sha256-dSEl7edITEIO6Ppne6BLwrtBTaLUKGEtuGQYn7Zdx3g=";
   };
 
   nativeBuildInputs = [ gettext ];
