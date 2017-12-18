From: "Michael Alan Dorman" <mdorman@ironicdesign.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] org-packages: 2017-12-18
Date: Mon, 18 Dec 2017 19:15:24 +0000
Message-ID: <32820.patch.018db6a168b3@nixpkgs.nixlore.dev>
In-Reply-To: <32820@nixpkgs.nixlore.dev>
References: <32820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32820/commits/018db6a168b399cd931de37b8ceb398e4e02e000
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs-modes/org-generated.nix            | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/emacs-modes/org-generated.nix b/pkgs/applications/editors/emacs-modes/org-generated.nix
index 9c9e76dad827..ba270425897a 100644
--- a/pkgs/applications/editors/emacs-modes/org-generated.nix
+++ b/pkgs/applications/editors/emacs-modes/org-generated.nix
@@ -1,10 +1,10 @@
 { callPackage }: {
     org = callPackage ({ elpaBuild, fetchurl, lib }: elpaBuild {
         pname = "org";
-        version = "20171205";
+        version = "20171218";
         src = fetchurl {
-          url = "http://orgmode.org/elpa/org-20171205.tar";
-          sha256 = "0n8v5x50p8p52wwszzhf5y39ll2aaackvi64ldchnj06lqy3ni88";
+          url = "http://orgmode.org/elpa/org-20171218.tar";
+          sha256 = "01w09hl1l03bxa31af6k433h6i2cwaxwd1v6n87zjnbwwlli2la6";
         };
         packageRequires = [];
         meta = {
@@ -14,10 +14,10 @@
       }) {};
     org-plus-contrib = callPackage ({ elpaBuild, fetchurl, lib }: elpaBuild {
         pname = "org-plus-contrib";
-        version = "20171205";
+        version = "20171218";
         src = fetchurl {
-          url = "http://orgmode.org/elpa/org-plus-contrib-20171205.tar";
-          sha256 = "1y61csa284gy8l0fj0mv67mkm4fsi4lz401987qp6a6z260df4n5";
+          url = "http://orgmode.org/elpa/org-plus-contrib-20171218.tar";
+          sha256 = "1dndmv99sjl2nknlj76235yygdpwgq61gp3mqgsihjyr9irsp58d";
         };
         packageRequires = [];
         meta = {
