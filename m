From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] python3Packages.django: 5.2.19 -> 5.2.20
Date: Thu, 24 Dec 2026 09:40:57 +0000
Message-ID: <606832.patch.038934f8b9b2@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/038934f8b9b235ff9e4d5c0c7f06a1afd1d93e48
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094057.XeKYdTAcbo-xU7wACHEqtOF1nz6KhtGfMDx6vY7LLBk@z>

https://docs.djangoproject.com/en/5.2/releases/5.2.20/
https://www.djangoproject.com/weblog/2026/dec/02/security-releases/

Fixes:
CVE-2026-115868, CVE-2026-125673, CVE-2026-119642, CVE-2026-127929,
CVE-2026-132809, CVE-2026-132092

(cherry picked from commit 1508f7feffc07b80ee503812dba92b6ea76e69dd)
---
 pkgs/development/python-modules/django/5.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django/5.nix b/pkgs/development/python-modules/django/5.nix
index a47d599782a4..e69945cd45af 100644
--- a/pkgs/development/python-modules/django/5.nix
+++ b/pkgs/development/python-modules/django/5.nix
@@ -41,14 +41,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "django";
-  version = "5.2.19";
+  version = "5.2.20";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "django";
     repo = "django";
     tag = finalAttrs.version;
-    hash = "sha256-XnSmncUWLnWLGRCvWC1AsBfNJnxg2dLnv5asLGXV3c0=";
+    hash = "sha256-NRkroj/OrCG9e3hysvdLkw+CPyeF74/cWtxxgE7lbmY=";
   };
 
   patches = [
