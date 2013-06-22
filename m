From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/47] Backport ess from 38d22b48 to the new emacsPackages location.
Date: Sat, 22 Jun 2013 00:04:59 +0000
Message-ID: <664.patch.2fa8d9f73641@nixpkgs.nixlore.dev>
In-Reply-To: <664@nixpkgs.nixlore.dev>
References: <664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/664/commits/2fa8d9f73641f8ab22101b1f27096a1ff4e49aee
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Moritz Ulrich <moritz@tarn-vedra.de>
---
 pkgs/top-level/emacs-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 8df5bb276c64..eee8365c9882 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -24,6 +24,7 @@ let
     emacsSessionManagement = callPackage ../applications/editors/emacs-modes/session-management-for-emacs { };
     emacsw3m = callPackage ../applications/editors/emacs-modes/emacs-w3m { };
     emms = callPackage ../applications/editors/emacs-modes/emms { };
+    ess = callPackage ../applications/editors/emacs-modes/ess { };
     flymakeCursor = callPackage ../applications/editors/emacs-modes/flymake-cursor { };
     gh = callPackage ../applications/editors/emacs-modes/gh { };
     graphvizDot = callPackage ../applications/editors/emacs-modes/graphviz-dot { };
