From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gagit: 4 -> 5
Date: Tue, 22 Dec 2026 16:52:53 +0000
Message-ID: <606032.patch.c5151c4b3821@nixpkgs.nixlore.dev>
In-Reply-To: <606032@nixpkgs.nixlore.dev>
References: <606032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606032/commits/c5151c4b382104cc3ce9c654b9b6b664b533d6a7
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gagit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ga/gagit/package.nix b/pkgs/by-name/ga/gagit/package.nix
index 9208b988fc4c..031c2ca2b6b7 100644
--- a/pkgs/by-name/ga/gagit/package.nix
+++ b/pkgs/by-name/ga/gagit/package.nix
@@ -11,11 +11,11 @@
 
 resholve.mkDerivation (finalAttrs: {
   pname = "gagit";
-  version = "4";
+  version = "5";
 
   src = fetchzip {
     url = "https://gitweb.gentoo.org/proj/gagit.git/snapshot/gagit-${finalAttrs.version}.tar.gz";
-    hash = "sha256-V8qLZu2dpbUbpHZ5AH7Zr6HcgujjnWw9DFLF4K57RCc=";
+    hash = "sha256-WoWrl+8DnKd7ZjCtcdi/bYNkPYegQrKC7vNAy0sx38M=";
   };
 
   __structuredAttrs = true;
