From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sillytavern: 1.19.1 -> 1.20.2
Date: Sat, 02 Jan 2027 14:40:18 +0000
Message-ID: <610644.patch.bfe7badb2900@nixpkgs.nixlore.dev>
In-Reply-To: <610644@nixpkgs.nixlore.dev>
References: <610644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610644/commits/bfe7badb29006d193a776eb4d82d2aeaa2b1e550
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sillytavern/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/sillytavern/package.nix b/pkgs/by-name/si/sillytavern/package.nix
index 4fbd855a13a5..d6f421be8985 100644
--- a/pkgs/by-name/si/sillytavern/package.nix
+++ b/pkgs/by-name/si/sillytavern/package.nix
@@ -5,15 +5,15 @@
 }:
 buildNpmPackage (finalAttrs: {
   pname = "sillytavern";
-  version = "1.19.1";
+  version = "1.20.2";
 
   src = fetchFromGitHub {
     owner = "SillyTavern";
     repo = "SillyTavern";
     tag = finalAttrs.version;
-    hash = "sha256-igzzV64pqD7d5nyFMuAbagTTuKY8m/BC3FKKjpi90IU=";
+    hash = "sha256-OGFKjT7v+7y2nmbqMtdfNsGiD5pzT4bJbQtPETEduOw=";
   };
-  npmDepsHash = "sha256-DL+4AP7EVHdeKzuuxiTJQJJleXihkiow98OojTf1Uqs=";
+  npmDepsHash = "sha256-o9EdmwTYdGPbVYq55UwJxL0HwsZKr05mC1QCERvmNFo=";
 
   dontNpmBuild = true;
 
