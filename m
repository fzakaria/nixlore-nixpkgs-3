From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtk-doc: 1.36.1 -> 1.37.1
Date: Fri, 01 Jan 2027 00:56:20 +0000
Message-ID: <610007.patch.ca8e2a45c3f5@nixpkgs.nixlore.dev>
In-Reply-To: <610007@nixpkgs.nixlore.dev>
References: <610007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610007/commits/ca8e2a45c3f55e0d17926fd6204637a94c1d9c4f
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://gitlab.gnome.org/GNOME/gtk-doc/-/blob/1.37.1/NEWS
diff: https://gitlab.gnome.org/GNOME/gtk-doc/-/compare/1.36.1...1.37.1
---
 pkgs/by-name/gt/gtk-doc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gt/gtk-doc/package.nix b/pkgs/by-name/gt/gtk-doc/package.nix
index 50d82bff7b61..72bc654f8aea 100644
--- a/pkgs/by-name/gt/gtk-doc/package.nix
+++ b/pkgs/by-name/gt/gtk-doc/package.nix
@@ -17,7 +17,7 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "gtk-doc";
-  version = "1.36.1";
+  version = "1.37.1";
 
   outputDevdoc = "out";
 
@@ -28,7 +28,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     owner = "GNOME";
     repo = "gtk-doc";
     tag = finalAttrs.version;
-    hash = "sha256-8hB43BCAtT1B7/ak2i0FAlYD3Kb4rNCWfsJ+wqGu3FA=";
+    hash = "sha256-SrW4DyaFicZO699nREPAjzDsR22UJtWwE80TuLWGR+k=";
   };
 
   postPatch = ''
