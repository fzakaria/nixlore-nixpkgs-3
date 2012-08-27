From: "Alexander Foremny" <alexanderforemny@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] Remove curl from buildInputs
Date: Mon, 27 Aug 2012 09:01:29 +0000
Message-ID: <117.patch.c98559a6fc70@nixpkgs.nixlore.dev>
In-Reply-To: <117@nixpkgs.nixlore.dev>
References: <117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117/commits/c98559a6fc7012cc556c0bca32f23ec01f16dd1f
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/plowshare/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/plowshare/default.nix b/pkgs/tools/misc/plowshare/default.nix
index 4ee6a84548b0..5e684cfa377f 100644
--- a/pkgs/tools/misc/plowshare/default.nix
+++ b/pkgs/tools/misc/plowshare/default.nix
@@ -13,7 +13,7 @@ in stdenv.mkDerivation {
     sha256 = "0clryfssaa4rjvsy760p51ppq1275lwvhm9jh3g4mi973xv4n8si";
   };
 
-  buildInputs = [ makeWrapper curl ];
+  buildInputs = [ makeWrapper ];
 
   phases = [ "unpackPhase" "installPhase" "fixupPhase" ];
 
