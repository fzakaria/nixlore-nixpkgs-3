From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-widget-tweaks: 1.5.1 -> 1.7.0
Date: Sun, 22 Nov 2026 18:31:53 +0000
Message-ID: <591809.patch.a21af186c24a@nixpkgs.nixlore.dev>
In-Reply-To: <591809@nixpkgs.nixlore.dev>
References: <591809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591809/commits/a21af186c24a074aec5963fa338d64dd698fcb45
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-widget-tweaks/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-widget-tweaks/default.nix b/pkgs/development/python-modules/django-widget-tweaks/default.nix
index 2941e9838669..c65d6805e18d 100644
--- a/pkgs/development/python-modules/django-widget-tweaks/default.nix
+++ b/pkgs/development/python-modules/django-widget-tweaks/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "django-widget-tweaks";
-  version = "1.5.1";
+  version = "1.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "django-commons";
     repo = "django-widget-tweaks";
     tag = version;
-    hash = "sha256-ymjBuNGfndUwQdBU2xnc9CA51oOaEPA+RaAspJMKQ04=";
+    hash = "sha256-wmOOxyAgNOsQJTZKhJCbRgkN2OlCxeoiKOVsfG4wzyg=";
   };
 
   build-system = [ setuptools-scm ];
