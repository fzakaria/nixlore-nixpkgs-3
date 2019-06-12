From: "Daniel Vianna" <dmlvianna@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/25] Update pkgs/development/python-modules/pytest-watch/default.nix
Date: Wed, 12 Jun 2019 02:04:48 +0000
Message-ID: <63007.patch.ea05d28e9944@nixpkgs.nixlore.dev>
In-Reply-To: <63007@nixpkgs.nixlore.dev>
References: <63007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63007/commits/ea05d28e99449f1f27eb70086b84e6e1b6720ebc
X-GitHub-Login: pasunboneleve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: worldofpeace <worldofpeace@protonmail.ch>
---
 pkgs/development/python-modules/pytest-watch/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytest-watch/default.nix b/pkgs/development/python-modules/pytest-watch/default.nix
index 7b16a32c8612..0853bdedda17 100644
--- a/pkgs/development/python-modules/pytest-watch/default.nix
+++ b/pkgs/development/python-modules/pytest-watch/default.nix
@@ -20,7 +20,6 @@ buildPythonPackage rec {
 
   # No Tests
   doCheck = false;
-  buildInputs = [ pytest ];
   propagatedBuildInputs = [ colorama docopt watchdog ];
   
   meta = with lib; {
