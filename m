From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/19] Try::Tiny::ByClass:init at 0.30
Date: Tue, 02 Jul 2019 12:42:58 +0000
Message-ID: <64137.patch.131144fe4ef2@nixpkgs.nixlore.dev>
In-Reply-To: <64137@nixpkgs.nixlore.dev>
References: <64137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64137/commits/131144fe4ef2b6e600e3fd10c51b4f4b2a4d8233
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index acf488e662b1..c0181609b58e 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -17323,7 +17323,8 @@ let
       license = stdenv.lib.licenses.mit;
     };
   };
-
+  
+  
   Twiggy = buildPerlPackage rec {
      name = "Twiggy-0.1025";
      src = fetchurl {
