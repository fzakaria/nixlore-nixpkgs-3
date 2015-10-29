From: "Aycan iRiCAN" <iricanaycan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emacsPackagesNg: Bump git-gutter version to 20150930
Date: Thu, 29 Oct 2015 05:57:48 +0000
Message-ID: <10686.patch.e9c89c749693@nixpkgs.nixlore.dev>
In-Reply-To: <10686@nixpkgs.nixlore.dev>
References: <10686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10686/commits/e9c89c749693ee50da22a2f0dea32f9db2e57a4a
X-GitHub-Login: aycanirican
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 936fc99d6397..5257d5c21b3d 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -745,7 +745,7 @@ let self = _self // overrides;
 
   git-gutter = melpaBuild rec {
     pname = "git-gutter";
-    version = "0.83";
+    version = "20150930";
     src = fetchFromGitHub {
       owner  = "syohex";
       repo   = "emacs-git-gutter";
