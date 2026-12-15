From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svelte-check: 4.7.8 -> 4.8.1
Date: Tue, 15 Dec 2026 18:54:52 +0000
Message-ID: <602906.patch.ddc24dec6fde@nixpkgs.nixlore.dev>
In-Reply-To: <602906@nixpkgs.nixlore.dev>
References: <602906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602906/commits/ddc24dec6fdeb8166792301428e2986c82c4e9d6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215185452.NmxCSdO4vrjZB54Z_9n7Wlh1TmimZnXHd87wU3Z5wBY@z>

---
 pkgs/by-name/sv/svelte-check/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sv/svelte-check/package.nix b/pkgs/by-name/sv/svelte-check/package.nix
index 82410b06ceb0..726242bedd03 100644
--- a/pkgs/by-name/sv/svelte-check/package.nix
+++ b/pkgs/by-name/sv/svelte-check/package.nix
@@ -15,13 +15,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "svelte-check";
-  version = "4.7.8";
+  version = "4.8.1";
 
   src = fetchFromGitHub {
     owner = "sveltejs";
     repo = "language-tools";
     tag = "svelte-check@${finalAttrs.version}";
-    hash = "sha256-UjNOWCKSFIyO4wAxlhY8wsnc3uxpnxDvQpEzjgT/M+A=";
+    hash = "sha256-fVeRmIRGShYiMtbu+L0N7EpQrG4NQa6Fw+ywnBu4kkI=";
   };
 
   pnpmWorkspaces = [ "svelte-check..." ];
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 3;
-    hash = "sha256-9mdeJk8HDpR+l4pX4l/M1ENz36KKkLNTTk1z/9tjqGA=";
+    hash = "sha256-TKcT4r1i+9s1ZY9WlON89kg7H776jD72PA4+a0Nqp68=";
   };
 
   nativeBuildInputs = [
