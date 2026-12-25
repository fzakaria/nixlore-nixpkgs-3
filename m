From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pflogsumm: add kamadorueda to maintainers
Date: Fri, 25 Dec 2026 19:47:26 +0000
Message-ID: <607355.patch.6298f3350ea7@nixpkgs.nixlore.dev>
In-Reply-To: <607355@nixpkgs.nixlore.dev>
References: <607355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607355/commits/6298f3350ea7c426abc3485b2599b6e1d71c8f71
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-6)
---
 pkgs/by-name/pf/pflogsumm/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pf/pflogsumm/package.nix b/pkgs/by-name/pf/pflogsumm/package.nix
index f88ed143e36c..96168fc3baa1 100644
--- a/pkgs/by-name/pf/pflogsumm/package.nix
+++ b/pkgs/by-name/pf/pflogsumm/package.nix
@@ -34,7 +34,7 @@ perlPackages.buildPerlPackage rec {
 
   meta = {
     homepage = "http://jimsun.linxnet.com/postfix_contrib.html";
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.kamadorueda ];
     description = "Postfix activity overview";
     mainProgram = "pflogsumm";
     license = lib.licenses.gpl2Plus;
