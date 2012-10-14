From: "Jack Cummings" <jack@mudshark.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] - typo in fixed derivation
Date: Sun, 14 Oct 2012 06:54:39 +0000
Message-ID: <152.patch.acfa2e53836c@nixpkgs.nixlore.dev>
In-Reply-To: <152@nixpkgs.nixlore.dev>
References: <152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152/commits/acfa2e53836c512d5ada0e4330ddfb6ef42b54d9
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/flactag/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/flactag/default.nix b/pkgs/applications/audio/flactag/default.nix
index fa61676eb0e6..e7ea86323fbc 100644
--- a/pkgs/applications/audio/flactag/default.nix
+++ b/pkgs/applications/audio/flactag/default.nix
@@ -5,7 +5,7 @@ stdenv.mkDerivation rec {
   name = "flactag-${ver}";
 
   src = fetchurl {
-    url = "mirror://sourceforge/flactag/v$ver}/${name}.tar.gz";
+    url = "mirror://sourceforge/flactag/v${ver}/${name}.tar.gz";
     sha256 = "c96718ac3ed3a0af494a1970ff64a606bfa54ac78854c5d1c7c19586177335b2";
   };
 
