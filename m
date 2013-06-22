From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/47] Remove unnecessary function argument.
Date: Sat, 22 Jun 2013 00:04:30 +0000
Message-ID: <664.patch.e97df767f6b0@nixpkgs.nixlore.dev>
In-Reply-To: <664@nixpkgs.nixlore.dev>
References: <664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/664/commits/e97df767f6b0751f0d49948cb05dc17834d0b304
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Moritz Ulrich <moritz@tarn-vedra.de>
---
 pkgs/applications/editors/emacs-modes/package-el/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs-modes/package-el/default.nix b/pkgs/applications/editors/emacs-modes/package-el/default.nix
index e39d82d203fc..de8b93151af3 100644
--- a/pkgs/applications/editors/emacs-modes/package-el/default.nix
+++ b/pkgs/applications/editors/emacs-modes/package-el/default.nix
@@ -1,6 +1,6 @@
 { stdenv, runCommand, emacs, gnutar}:
 
-args @ { name, src, deps ? [], flags ? [], ... }:
+args @ { name, src, deps ? [], ... }:
 
 with stdenv.lib;
 
