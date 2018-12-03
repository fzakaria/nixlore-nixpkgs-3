From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pyre: remove unused makeWrapper
Date: Mon, 03 Dec 2018 01:31:32 +0000
Message-ID: <51424.patch.92cba3aa0c6c@nixpkgs.nixlore.dev>
In-Reply-To: <51424@nixpkgs.nixlore.dev>
References: <51424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51424/commits/92cba3aa0c6c4c20afb9a3da0ea42fc31b94273e
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/pyre/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/tools/pyre/default.nix b/pkgs/development/tools/pyre/default.nix
index c71e9e821da6..fb6c8dd84bef 100644
--- a/pkgs/development/tools/pyre/default.nix
+++ b/pkgs/development/tools/pyre/default.nix
@@ -29,8 +29,6 @@ let
 
   src = pyre-src;
 
-  nativeBuildInputs = [ makeWrapper ];
-
   buildInputs = with ocamlPackages; [
     ocaml
     findlib
