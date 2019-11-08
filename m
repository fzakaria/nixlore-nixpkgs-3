From: "Oleksii Filonenko" <brightone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply changes from code review
Date: Fri, 08 Nov 2019 11:55:09 +0000
Message-ID: <73038.patch.c3bece90929e@nixpkgs.nixlore.dev>
In-Reply-To: <73038@nixpkgs.nixlore.dev>
References: <73038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73038/commits/c3bece90929ecf9e1581c257a4fbbb3c6ac63e92
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: zimbatm <zimbatm@users.noreply.github.com>
---
 pkgs/applications/misc/epr/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/epr/default.nix b/pkgs/applications/misc/epr/default.nix
index aa5b36fe83a0..f67c15f0a994 100644
--- a/pkgs/applications/misc/epr/default.nix
+++ b/pkgs/applications/misc/epr/default.nix
@@ -1,4 +1,4 @@
-{ lib, python3Packages, fetchFromGitHub, ncurses }:
+{ lib, python3Packages, fetchFromGitHub }:
 
 python3Packages.buildPythonApplication rec {
   pname = "epr";
