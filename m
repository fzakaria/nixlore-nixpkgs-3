From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/development/compilers/crystal/default.nix
Date: Tue, 18 Feb 2020 00:09:39 +0000
Message-ID: <80390.patch.a0dae99f90d8@nixpkgs.nixlore.dev>
In-Reply-To: <80390@nixpkgs.nixlore.dev>
References: <80390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80390/commits/a0dae99f90d8b7f1606391fce2dfeaf46e42fd26
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Yegor Timoshenko <yegortimoshenko@riseup.net>
---
 pkgs/development/compilers/crystal/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
index 27ee02fa8f69..5fc4b3f23221 100644
--- a/pkgs/development/compilers/crystal/default.nix
+++ b/pkgs/development/compilers/crystal/default.nix
@@ -280,7 +280,7 @@ in rec {
 
   crystal_0_33 = generic {
     version = "0.33.0";
-    sha256  = "1zg0qixcws81s083wrh54hp83ng2pa8iyyafaha55mzrh8293jbi";
+    sha256 = "1zg0qixcws81s083wrh54hp83ng2pa8iyyafaha55mzrh8293jbi";
     binary = binaryCrystal_0_32;
   };
 
