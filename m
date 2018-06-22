From: "Assassinkin" <iuns@outlook.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.monty: Add a short description
Date: Fri, 22 Jun 2018 11:55:53 +0000
Message-ID: <42367.patch.e84a8bf83d64@nixpkgs.nixlore.dev>
In-Reply-To: <42367@nixpkgs.nixlore.dev>
References: <42367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42367/commits/e84a8bf83d64bc55d58ecbdbddc9a45156c0d752
X-GitHub-Login: PsyanticY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/monty/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/monty/default.nix b/pkgs/development/python-modules/monty/default.nix
index f3a564397b5f..e53098f6f232 100644
--- a/pkgs/development/python-modules/monty/default.nix
+++ b/pkgs/development/python-modules/monty/default.nix
@@ -24,6 +24,7 @@ buildPythonPackage rec {
   '';
 
   meta = with stdenv.lib; {
+    description = "Serves as a complement to the Python standard library by providing a suite of tools to solve many common problems";
     longDescription = "
       Monty implements supplementary useful functions for Python that are not part of the 
       standard library. Examples include useful utilities like transparent support for zipped files, useful design 
