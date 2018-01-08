From: "Michael Alan Dorman" <mdorman@ironicdesign.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] org-packages: 2018-01-08
Date: Mon, 08 Jan 2018 18:03:31 +0000
Message-ID: <33622.patch.c82c8b4a135e@nixpkgs.nixlore.dev>
In-Reply-To: <33622@nixpkgs.nixlore.dev>
References: <33622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33622/commits/c82c8b4a135e00b87afb86a2f5c760a13edc31b7
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs-modes/org-generated.nix            | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/emacs-modes/org-generated.nix b/pkgs/applications/editors/emacs-modes/org-generated.nix
index 933dfd9d3d06..b173dcff936c 100644
--- a/pkgs/applications/editors/emacs-modes/org-generated.nix
+++ b/pkgs/applications/editors/emacs-modes/org-generated.nix
@@ -1,10 +1,10 @@
 { callPackage }: {
     org = callPackage ({ elpaBuild, fetchurl, lib }: elpaBuild {
         pname = "org";
-        version = "20180102";
+        version = "20180108";
         src = fetchurl {
-          url = "https://orgmode.org/elpa/org-20180102.tar";
-          sha256 = "1jz92wv637x1kp726kgcc29s4s4rscfhb7rhhnr69ny83r1hlczi";
+          url = "https://orgmode.org/elpa/org-20180108.tar";
+          sha256 = "02rs7zi3dzps0mlyfbgiywd2smnlw0pk8ps1nqk0d5hx3n6d15yv";
         };
         packageRequires = [];
         meta = {
@@ -14,10 +14,10 @@
       }) {};
     org-plus-contrib = callPackage ({ elpaBuild, fetchurl, lib }: elpaBuild {
         pname = "org-plus-contrib";
-        version = "20180102";
+        version = "20180108";
         src = fetchurl {
-          url = "https://orgmode.org/elpa/org-plus-contrib-20180102.tar";
-          sha256 = "02ajqc8k44w2gskjazkglmn2v0jsxfns0wq3pgslhb7ychs3yrlv";
+          url = "https://orgmode.org/elpa/org-plus-contrib-20180108.tar";
+          sha256 = "10mhiqsrxxmhsy8dl88r456shx6ajm4w19pz259b960551r596iz";
         };
         packageRequires = [];
         meta = {
