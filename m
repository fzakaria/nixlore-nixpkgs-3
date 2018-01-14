From: "Leon Schuermann" <leon.git@is.currently.online>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] woof: remove python as runtimeDep
Date: Sun, 14 Jan 2018 16:52:58 +0000
Message-ID: <33861.patch.37972482d024@nixpkgs.nixlore.dev>
In-Reply-To: <33861@nixpkgs.nixlore.dev>
References: <33861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33861/commits/37972482d02417b7f14932a3fba4937f934a7dfd
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/woof/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/misc/woof/default.nix b/pkgs/tools/misc/woof/default.nix
index 29bbddf15725..1fd9f4567054 100644
--- a/pkgs/tools/misc/woof/default.nix
+++ b/pkgs/tools/misc/woof/default.nix
@@ -10,7 +10,6 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [ python ];
-  runtimeDeps = [ python ];
 
   unpackPhase = "true";
 
