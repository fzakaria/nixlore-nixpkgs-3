From: "Michael Alan Dorman" <mdorman@ironicdesign.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] org-packages: 2017-12-26
Date: Wed, 27 Dec 2017 14:02:52 +0000
Message-ID: <33108.patch.a998ee41e5f5@nixpkgs.nixlore.dev>
In-Reply-To: <33108@nixpkgs.nixlore.dev>
References: <33108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33108/commits/a998ee41e5f56cae312184bbc8d14f9a92d0da66
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs-modes/org-generated.nix            | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/emacs-modes/org-generated.nix b/pkgs/applications/editors/emacs-modes/org-generated.nix
index ba270425897a..ae80ab2ba8dc 100644
--- a/pkgs/applications/editors/emacs-modes/org-generated.nix
+++ b/pkgs/applications/editors/emacs-modes/org-generated.nix
@@ -1,10 +1,10 @@
 { callPackage }: {
     org = callPackage ({ elpaBuild, fetchurl, lib }: elpaBuild {
         pname = "org";
-        version = "20171218";
+        version = "20171225";
         src = fetchurl {
-          url = "http://orgmode.org/elpa/org-20171218.tar";
-          sha256 = "01w09hl1l03bxa31af6k433h6i2cwaxwd1v6n87zjnbwwlli2la6";
+          url = "http://orgmode.org/elpa/org-20171225.tar";
+          sha256 = "1wp1mbp0b8vygrlx0bb79d9zb91kca13nlhrxh59h9w496jj30dy";
         };
         packageRequires = [];
         meta = {
@@ -14,10 +14,10 @@
       }) {};
     org-plus-contrib = callPackage ({ elpaBuild, fetchurl, lib }: elpaBuild {
         pname = "org-plus-contrib";
-        version = "20171218";
+        version = "20171225";
         src = fetchurl {
-          url = "http://orgmode.org/elpa/org-plus-contrib-20171218.tar";
-          sha256 = "1dndmv99sjl2nknlj76235yygdpwgq61gp3mqgsihjyr9irsp58d";
+          url = "http://orgmode.org/elpa/org-plus-contrib-20171225.tar";
+          sha256 = "10d44sqm9sh8gjy7xlnpqhyq35yxdijjm2322khc5bylvq60ianc";
         };
         packageRequires = [];
         meta = {
