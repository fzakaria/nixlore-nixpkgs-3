From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyenphase: 6.1.1 -> 6.2.0
Date: Mon, 28 Dec 2026 21:28:04 +0000
Message-ID: <608671.patch.4d20db3bd8bc@nixpkgs.nixlore.dev>
In-Reply-To: <608671@nixpkgs.nixlore.dev>
References: <608671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608671/commits/4d20db3bd8bccbec2777b9e92f19f17164fa3f6d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyenphase/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyenphase/default.nix b/pkgs/development/python-modules/pyenphase/default.nix
index 46be6239bc38..81a41bc64682 100644
--- a/pkgs/development/python-modules/pyenphase/default.nix
+++ b/pkgs/development/python-modules/pyenphase/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyenphase";
-  version = "6.1.1";
+  version = "6.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyenphase";
     repo = "pyenphase";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NCTQCcr6T5fhXUZXdYVS8EGmDtoUfufu4WKJQZ28wHI=";
+    hash = "sha256-VgehL1JlxIze3Dy5E7OAyJMdL6+Pt8nxQEbbXr8TGUk=";
   };
 
   pythonRelaxDeps = [ "tenacity" ];
