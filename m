From: "jpathy" <15735913+jpathy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Cleanup
Date: Mon, 13 Aug 2018 06:11:01 +0000
Message-ID: <44970.patch.9c68eaf2ef70@nixpkgs.nixlore.dev>
In-Reply-To: <44970@nixpkgs.nixlore.dev>
References: <44970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44970/commits/9c68eaf2ef70c36457e09613c61a128d4c4a94e1
X-GitHub-Login: jpathy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/nextpnr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/nextpnr/default.nix b/pkgs/development/compilers/nextpnr/default.nix
index dab99abaf173..91a9e3686e4e 100644
--- a/pkgs/development/compilers/nextpnr/default.nix
+++ b/pkgs/development/compilers/nextpnr/default.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
     '';
     homepage = https://github.com/YosysHQ/nextpnr;
     license = stdenv.lib.licenses.isc;
-    maintainers = with stdenv.lib.maintainers; [ jpathy ];
-    platforms = stdenv.lib.platforms.linux;
+    maintainers = with maintainers; [ jpathy ];
+    platforms = platforms.linux;
   };
 }
