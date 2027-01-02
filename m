From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] peazip: 11.5.0 -> 11.6.0
Date: Sat, 02 Jan 2027 13:26:55 +0000
Message-ID: <610560.patch.d8fb6a8a1b57@nixpkgs.nixlore.dev>
In-Reply-To: <610560@nixpkgs.nixlore.dev>
References: <610560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610560/commits/d8fb6a8a1b571abb4c9dc5e08e7dfefbd8ccaa0d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/peazip/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pe/peazip/package.nix b/pkgs/by-name/pe/peazip/package.nix
index 6392b64594c0..da4c3cb61d92 100644
--- a/pkgs/by-name/pe/peazip/package.nix
+++ b/pkgs/by-name/pe/peazip/package.nix
@@ -24,13 +24,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "peazip";
-  version = "11.5.0";
+  version = "11.6.0";
 
   src = fetchFromGitHub {
     owner = "peazip";
     repo = "peazip";
     rev = finalAttrs.version;
-    hash = "sha256-00zHZWYVP2j9QP8xGtwMmuKRCjscxeTjjF4RSWyBfic=";
+    hash = "sha256-KzQ7zQaoax4FTZsuvxJg5Zz6S1tuGWv3JyayrlIqpFM=";
   };
   sourceRoot = "${finalAttrs.src.name}/peazip-sources";
 
