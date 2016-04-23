From: "Nicolas Petton" <nicolas@petton.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs25pre: 25.0.92 -> 25.0.93
Date: Sat, 23 Apr 2016 07:20:43 +0000
Message-ID: <14918.patch.30dacc62f66a@nixpkgs.nixlore.dev>
In-Reply-To: <14918@nixpkgs.nixlore.dev>
References: <14918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14918/commits/30dacc62f66aa862e38300b5ef2646f5e3787293
X-GitHub-Login: NicolasPetton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/emacs-25/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs-25/default.nix b/pkgs/applications/editors/emacs-25/default.nix
index 93baa43abc32..c22092e665fa 100644
--- a/pkgs/applications/editors/emacs-25/default.nix
+++ b/pkgs/applications/editors/emacs-25/default.nix
@@ -28,8 +28,8 @@ stdenv.mkDerivation rec {
   builder = ./builder.sh;
 
   src = fetchurl {
-    url = "ftp://alpha.gnu.org/gnu/emacs/pretest/emacs-25.0.92.tar.xz";
-    sha256 = "13jnj1js2l90k4yk219r3z67fff90r6mniprsp0sgip2kaak75y2";
+    url = "ftp://alpha.gnu.org/gnu/emacs/pretest/emacs-25.0.93.tar.xz";
+    sha256 = "1wbr2n723ycg16rlg81v9x17w9ciy7qyckxplnwghlyfj6j9k4dk";
   };
 
   patches = lib.optionals stdenv.isDarwin [
