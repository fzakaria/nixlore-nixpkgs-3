From: "Svend Sorensen" <svend@ciffer.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nim: Add darwin platform
Date: Mon, 16 Nov 2015 23:08:59 +0000
Message-ID: <11078.patch.d4994d85e4c2@nixpkgs.nixlore.dev>
In-Reply-To: <11078@nixpkgs.nixlore.dev>
References: <11078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11078/commits/d4994d85e4c2aeec93c223678195b832299e1caf
X-GitHub-Login: svend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/nim/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/nim/default.nix b/pkgs/development/compilers/nim/default.nix
index 6444b7feeb88..142167e33736 100644
--- a/pkgs/development/compilers/nim/default.nix
+++ b/pkgs/development/compilers/nim/default.nix
@@ -23,6 +23,6 @@ stdenv.mkDerivation rec {
       homepage = http://nim-lang.org/;
       license = licenses.mit;
       maintainers = with maintainers; [ emery ];
-      platforms = platforms.linux; # arbitrary
+      platforms = platforms.linux ++ platforms.darwin; # arbitrary
     };
 }
