From: "obadz" <dav-github@odav.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ecryptfs: lib.maintainers vs maintainers
Date: Sun, 08 Mar 2015 01:58:49 +0000
Message-ID: <6708.patch.0ab7e429aa41@nixpkgs.nixlore.dev>
In-Reply-To: <6708@nixpkgs.nixlore.dev>
References: <6708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6708/commits/0ab7e429aa416cd58492bb1d445ddc9c40e7fabd
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ecryptfs/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/ecryptfs/default.nix b/pkgs/tools/security/ecryptfs/default.nix
index e0f27b5d732e..239ad596bbbe 100644
--- a/pkgs/tools/security/ecryptfs/default.nix
+++ b/pkgs/tools/security/ecryptfs/default.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation {
   meta = with stdenv.lib; {
     description = "Enterprise-class stacked cryptographic filesystem";
     license = licenses.gpl2Plus;
-    maintainers = [ lib.maintainers.obadz ];
+    maintainers = [ maintainers.obadz ];
     platforms = platforms.linux;
   };
 }
