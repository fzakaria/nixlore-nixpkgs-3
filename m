From: "leenaars" <michiel.ml@nlnet.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update default.nix
Date: Fri, 18 Dec 2015 00:26:00 +0000
Message-ID: <11800.patch.ead0459376e0@nixpkgs.nixlore.dev>
In-Reply-To: <11800@nixpkgs.nixlore.dev>
References: <11800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11800/commits/ead0459376e0220e6fd66bdcf37fc2ff9603cde6
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/softhsm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/softhsm/default.nix b/pkgs/tools/security/softhsm/default.nix
index b067f70a9e3f..ca5431a1d4fd 100644
--- a/pkgs/tools/security/softhsm/default.nix
+++ b/pkgs/tools/security/softhsm/default.nix
@@ -25,6 +25,6 @@ stdenv.mkDerivation rec {
     description = "cryptographic store accessible through a PKCS #11 interface";
     license = stdenv.lib.licenses.bsd;
     maintainers = with stdenv.lib.maintainers; [];
-    platforms = with stdenv.lib.platforms; all; 
+    platforms = with stdenv.lib.platforms; linux; 
   };
-}
\ No newline at end of file
+}
