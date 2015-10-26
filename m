From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] emacs-markdown-mode: fix misspelled license attribute
Date: Mon, 26 Oct 2015 18:16:13 +0000
Message-ID: <10629.patch.c7105ce93926@nixpkgs.nixlore.dev>
In-Reply-To: <10629@nixpkgs.nixlore.dev>
References: <10629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10629/commits/c7105ce93926829feb218818f0181f8f9a6e68b1
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/emacs-modes/markdown-mode/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs-modes/markdown-mode/default.nix b/pkgs/applications/editors/emacs-modes/markdown-mode/default.nix
index 032a2417c208..7176b289b8b5 100644
--- a/pkgs/applications/editors/emacs-modes/markdown-mode/default.nix
+++ b/pkgs/applications/editors/emacs-modes/markdown-mode/default.nix
@@ -24,5 +24,5 @@ stdenv.mkDerivation {
     install *.el *.elc $out/share/emacs/site-lisp
   '';
 
-  meta.license = stdenv.lib.license.gpl3Plus;
+  meta.license = stdenv.lib.licenses.gpl3Plus;
 }
