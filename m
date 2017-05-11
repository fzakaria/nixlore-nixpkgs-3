From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] proofgeneral: 2017-03-13 -> 2017-05-06
Date: Thu, 11 May 2017 01:03:26 +0000
Message-ID: <25695.patch.d9bead11d35a@nixpkgs.nixlore.dev>
In-Reply-To: <25695@nixpkgs.nixlore.dev>
References: <25695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25695/commits/d9bead11d35afe5d323d2363a41e7f3ae6289475
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/emacs-modes/proofgeneral/HEAD.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs-modes/proofgeneral/HEAD.nix b/pkgs/applications/editors/emacs-modes/proofgeneral/HEAD.nix
index a13cd1958e39..ef049c6f293a 100644
--- a/pkgs/applications/editors/emacs-modes/proofgeneral/HEAD.nix
+++ b/pkgs/applications/editors/emacs-modes/proofgeneral/HEAD.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation (rec {
   name = "ProofGeneral-unstable-${version}";
-  version = "2017-03-13";
+  version = "2017-05-06";
 
   src = fetchgit {
     url = "https://github.com/ProofGeneral/PG.git";
