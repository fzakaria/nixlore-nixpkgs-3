From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svelte-language-server: 0.18.8 -> 0.19.3
Date: Wed, 23 Dec 2026 18:02:47 +0000
Message-ID: <606566.patch.057121392e0c@nixpkgs.nixlore.dev>
In-Reply-To: <606566@nixpkgs.nixlore.dev>
References: <606566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606566/commits/057121392e0cc62e4fe6b9172dd35f88aaa2893d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svelte-language-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sv/svelte-language-server/package.nix b/pkgs/by-name/sv/svelte-language-server/package.nix
index 41be56538766..3fec8917145f 100644
--- a/pkgs/by-name/sv/svelte-language-server/package.nix
+++ b/pkgs/by-name/sv/svelte-language-server/package.nix
@@ -14,13 +14,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "svelte-language-server";
-  version = "0.18.8";
+  version = "0.19.3";
 
   src = fetchFromGitHub {
     owner = "sveltejs";
     repo = "language-tools";
     tag = "svelte-language-server@${finalAttrs.version}";
-    hash = "sha256-acqwp1WZ//ydZnA8tIn3e0upLsd8pkiGM2bKREUobsI=";
+    hash = "sha256-DQ8vdf5EC0EEIkQ1cJIn4cNHfSeNjO7hez0K2yi5TDE=";
   };
 
   pnpmWorkspaces = [ "svelte-language-server..." ];
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 3;
-    hash = "sha256-/sEHGim4bSlg77qUeOFAPbTjH88gncTXuMcJBABLwdM=";
+    hash = "sha256-ihAm9a7rdldpJiCo3LXS4nfKM+8v+MkF90PhlUozdbs=";
   };
 
   nativeBuildInputs = [
