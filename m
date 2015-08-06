From: "cbpark" <cbpark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gsl: fix sha256 of the patch
Date: Thu, 06 Aug 2015 08:05:36 +0000
Message-ID: <9143.patch.a3022aee705f@nixpkgs.nixlore.dev>
In-Reply-To: <9143@nixpkgs.nixlore.dev>
References: <9143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9143/commits/a3022aee705f07096b1d214de499e6da78a80453
X-GitHub-Login: cbpark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gsl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gsl/default.nix b/pkgs/development/libraries/gsl/default.nix
index 011e4ecd48e3..4165e28ec23f 100644
--- a/pkgs/development/libraries/gsl/default.nix
+++ b/pkgs/development/libraries/gsl/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
     (fetchpatch {
       name = "bug-39055.patch";
       url = "http://git.savannah.gnu.org/cgit/gsl.git/patch/?id=9cc12d0377";
-      sha256 = "1bmrmihi28cly9g9pq54kkix2jy59y7cd7h5fw4v1c7h5rc2qvs8";
+      sha256 = "0mdqa9w1p6cmli6976v4wi0sw9r4p5prkj7lzfd1877wk11c9c73";
     })
   ];
 
