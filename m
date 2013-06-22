From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/47] Update s.
Date: Sat, 22 Jun 2013 00:04:32 +0000
Message-ID: <664.patch.72170ded43f2@nixpkgs.nixlore.dev>
In-Reply-To: <664@nixpkgs.nixlore.dev>
References: <664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/664/commits/72170ded43f2d38c1ce5c70469653c7c918fe480
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Moritz Ulrich <moritz@tarn-vedra.de>
---
 pkgs/top-level/emacs-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index e462f44cc1ba..9bb296935b19 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -32,10 +32,10 @@ rec {
   };
 
   s = buildEmacsPackage {
-    name = "s-1.3.1";
+    name = "s-1.6.0";
     src = fetchurl {
-      url = "http://marmalade-repo.org/packages/s-1.3.1.el";
-      sha256 = "0n0xvdaldx1w2b2xs9ap1l0aslaj74bypphjfpc31hdfwpz8kjbi";
+      url = "http://marmalade-repo.org/packages/s-1.6.0.el";
+      sha256 = "1bda0yh8qbn13bmnvzxv6w4rk1gyn6sqnrfx7lyamw56vl2zxdqw";
     };
   };
 
