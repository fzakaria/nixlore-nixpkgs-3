From: "Sergey Mironov" <grrwlf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plowshare: version bump
Date: Sat, 29 Nov 2014 20:40:17 +0000
Message-ID: <5181.patch.2e95f697fb6d@nixpkgs.nixlore.dev>
In-Reply-To: <5181@nixpkgs.nixlore.dev>
References: <5181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5181/commits/2e95f697fb6de914b4fe0b0428d82d201c0841aa
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes games/adom downloader
---
 pkgs/tools/misc/plowshare/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/plowshare/default.nix b/pkgs/tools/misc/plowshare/default.nix
index df5c8a77e829..79cb29b20ca3 100644
--- a/pkgs/tools/misc/plowshare/default.nix
+++ b/pkgs/tools/misc/plowshare/default.nix
@@ -4,12 +4,12 @@ stdenv.mkDerivation rec {
 
   name = "plowshare4-${version}";
 
-  version = "20140714.0x5s0zn8";
+  version = "1.1.0";
 
   src = fetchgit {
     url = "https://code.google.com/p/plowshare/";
-    rev = "0b67463ca8684c3e9c93bd8164c461a41538e99f";
-    sha256 = "0x5s0zn88w2h0740n4yms6fhwbb19kjwbhaj3k9wrnz4m3112s1m";
+    rev = "87bd955e681ddda05009ca8594d727260989d5ed";
+    sha256 = "0cbsnalmr6fa1ijsn1j1p9fdqi3ii96bx3xabgvvbbqkl7q938f9";
   };
 
   buildInputs = [ makeWrapper ];
