From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Updated the SHA256 of the synergy package
Date: Thu, 04 Sep 2014 17:03:37 +0000
Message-ID: <3968.patch.35880f59c6d0@nixpkgs.nixlore.dev>
In-Reply-To: <3968@nixpkgs.nixlore.dev>
References: <3968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3968/commits/35880f59c6d090ef00c62de8d9bfbf7a688d8d54
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/synergy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/synergy/default.nix b/pkgs/applications/misc/synergy/default.nix
index df4c0ea97ebd..8c354052e624 100644
--- a/pkgs/applications/misc/synergy/default.nix
+++ b/pkgs/applications/misc/synergy/default.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "http://synergy-project.org/files/packages/${name}-r2398-Source.tar.gz";
-    sha256 = "19q8ck15f0jgpbzlm34dzp046wf3iiwa21s1qfyj5sj7xjxwa367";
+    sha256 = "c70cc5bbec47ea22bdc34107a1788cc37143c0fd8d8c4affba4f0257c26408a7";
   };
 
   patches = optional stdenv.isLinux ./cryptopp.patch;
