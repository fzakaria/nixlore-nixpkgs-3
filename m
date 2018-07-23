From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] org-packages: 2018-07-22
Date: Mon, 23 Jul 2018 11:53:46 +0000
Message-ID: <44007.patch.a0762a4eee9b@nixpkgs.nixlore.dev>
In-Reply-To: <44007@nixpkgs.nixlore.dev>
References: <44007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44007/commits/a0762a4eee9bd672ebb08f774132498d39f5e0c6
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs-modes/org-generated.nix          | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/emacs-modes/org-generated.nix b/pkgs/applications/editors/emacs-modes/org-generated.nix
index 54027073f012..32b6b703729f 100644
--- a/pkgs/applications/editors/emacs-modes/org-generated.nix
+++ b/pkgs/applications/editors/emacs-modes/org-generated.nix
@@ -3,10 +3,11 @@
     org = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "org";
-        version = "20180716";
+        ename = "org";
+        version = "20180723";
         src = fetchurl {
-          url = "http://orgmode.org/elpa/org-20180716.tar";
-          sha256 = "0gr57nfdncnxrxxzw87ni5i6zjh1mdxl9h8pw96msh1c47xhpk2d";
+          url = "http://orgmode.org/elpa/org-20180723.tar";
+          sha256 = "1mcgnba16lpyh55zjx4rcbmpygcmdnjjzvgv1rx0c3kz1h5fgzf8";
         };
         packageRequires = [];
         meta = {
@@ -17,10 +18,11 @@
     org-plus-contrib = callPackage ({ elpaBuild, fetchurl, lib }:
       elpaBuild {
         pname = "org-plus-contrib";
-        version = "20180716";
+        ename = "org-plus-contrib";
+        version = "20180723";
         src = fetchurl {
-          url = "http://orgmode.org/elpa/org-plus-contrib-20180716.tar";
-          sha256 = "0j4r3bcy96kcaab7cv2a5qd0mv8ddkr1qlihijk79l9nhsh2y4hm";
+          url = "http://orgmode.org/elpa/org-plus-contrib-20180723.tar";
+          sha256 = "1l34bagkm8mcyv5diprpbd4yjijkdvx1l54qpvi8bmvxjnzsm7mk";
         };
         packageRequires = [];
         meta = {
