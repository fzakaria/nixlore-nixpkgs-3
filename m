From: "Luis Pedro Coelho" <luis@luispedro.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] blast: init at 2.9.0
Date: Mon, 13 May 2019 05:52:24 +0000
Message-ID: <61430.patch.d0b28d6c9961@nixpkgs.nixlore.dev>
In-Reply-To: <61430@nixpkgs.nixlore.dev>
References: <61430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61430/commits/d0b28d6c996127f0d41477aa50beb1515169dcf8
X-GitHub-Login: luispedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/biology/blast/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/science/biology/blast/default.nix b/pkgs/applications/science/biology/blast/default.nix
index 13fdb1e6463e..06b57792d84e 100644
--- a/pkgs/applications/science/biology/blast/default.nix
+++ b/pkgs/applications/science/biology/blast/default.nix
@@ -82,7 +82,6 @@ stdenv.mkDerivation rec {
     patchShebangs $out/bin/update_blastdb.pl
   '';
 
-
   enableParallelBuilding = true;
 
   doCheck = true;
