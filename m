From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nauty: add timokau as a maintainer
Date: Thu, 04 Apr 2019 12:55:21 +0000
Message-ID: <58961.patch.15045e623383@nixpkgs.nixlore.dev>
In-Reply-To: <58961@nixpkgs.nixlore.dev>
References: <58961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58961/commits/15045e6233838c32847cbd60d267070f078e0262
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm interested in this package as a sage dependency.
---
 pkgs/applications/science/math/nauty/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/math/nauty/default.nix b/pkgs/applications/science/math/nauty/default.nix
index b16ea82a7af3..35c4fdb829b3 100644
--- a/pkgs/applications/science/math/nauty/default.nix
+++ b/pkgs/applications/science/math/nauty/default.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
     inherit version;
     description = ''Programs for computing automorphism groups of graphs and digraphs'';
     license = licenses.asl20;
-    maintainers = with maintainers; [ raskin ];
+    maintainers = with maintainers; [ raskin timokau ];
     platforms = platforms.linux;
     homepage = http://pallini.di.uniroma1.it/;
   };
