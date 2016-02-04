From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wine stable: 1.8 -> 1.8.1
Date: Thu, 04 Feb 2016 13:37:33 +0000
Message-ID: <12817.patch.6abe531aafd2@nixpkgs.nixlore.dev>
In-Reply-To: <12817@nixpkgs.nixlore.dev>
References: <12817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12817/commits/6abe531aafd2878f031d838a1353fda6f4989a85
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/wine/sources.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/emulators/wine/sources.nix b/pkgs/misc/emulators/wine/sources.nix
index 8c2caf8ab6c8..49c7e71af8a5 100644
--- a/pkgs/misc/emulators/wine/sources.nix
+++ b/pkgs/misc/emulators/wine/sources.nix
@@ -6,9 +6,9 @@ let fetchurl = args@{url, sha256, ...}:
 in rec {
 
   stable = fetchurl rec {
-    version = "1.8";
+    version = "1.8.1";
     url = "mirror://sourceforge/wine/wine-${version}.tar.bz2";
-    sha256 = "1x66lzpk7v8qx57clmcq5ag7yh3mqplf1plypwghgchjh70lafzk";
+    sha256 = "15ya496qq24ipqii7ij8x8h5x8n21vgqa4h6binb74w5mzdd76hl";
 
     ## see http://wiki.winehq.org/Gecko
     gecko32 = fetchurl rec {
