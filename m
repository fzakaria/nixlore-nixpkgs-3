From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svelte-check: 4.8.1 -> 4.8.2
Date: Sun, 27 Dec 2026 17:46:40 +0000
Message-ID: <608146.patch.10cd53a43c59@nixpkgs.nixlore.dev>
In-Reply-To: <608146@nixpkgs.nixlore.dev>
References: <608146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608146/commits/10cd53a43c59b549e15d5f47656acd7197c0b337
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svelte-check/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sv/svelte-check/package.nix b/pkgs/by-name/sv/svelte-check/package.nix
index 726242bedd03..171b3baa744e 100644
--- a/pkgs/by-name/sv/svelte-check/package.nix
+++ b/pkgs/by-name/sv/svelte-check/package.nix
@@ -15,13 +15,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "svelte-check";
-  version = "4.8.1";
+  version = "4.8.2";
 
   src = fetchFromGitHub {
     owner = "sveltejs";
     repo = "language-tools";
     tag = "svelte-check@${finalAttrs.version}";
-    hash = "sha256-fVeRmIRGShYiMtbu+L0N7EpQrG4NQa6Fw+ywnBu4kkI=";
+    hash = "sha256-DQ8vdf5EC0EEIkQ1cJIn4cNHfSeNjO7hez0K2yi5TDE=";
   };
 
   pnpmWorkspaces = [ "svelte-check..." ];
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 3;
-    hash = "sha256-TKcT4r1i+9s1ZY9WlON89kg7H776jD72PA4+a0Nqp68=";
+    hash = "sha256-8tc4L3SJsNE+oyhqVhZw8dAYNOyVdvWQvXq6n+Pvu9U=";
   };
 
   nativeBuildInputs = [
