From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mboxshell: 1.4.1 -> 1.5.0
Date: Thu, 26 Nov 2026 13:32:59 +0000
Message-ID: <593632.patch.c1d39ff8782d@nixpkgs.nixlore.dev>
In-Reply-To: <593632@nixpkgs.nixlore.dev>
References: <593632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593632/commits/c1d39ff8782d6c2ae3e32a3a58d00bfec880a152
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mb/mboxshell/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mb/mboxshell/package.nix b/pkgs/by-name/mb/mboxshell/package.nix
index 2d985bdf20c0..aeb4b02a6067 100644
--- a/pkgs/by-name/mb/mboxshell/package.nix
+++ b/pkgs/by-name/mb/mboxshell/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mboxshell";
-  version = "1.4.1";
+  version = "1.5.0";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "dcarrero";
     repo = "mboxshell";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XXINn0XxEutliBucSnS+pUPX7mcdFwrvmcQocSxd5Fc=";
+    hash = "sha256-8T3QgRKkTFVRGcKuQYdfxetCCbOTTSIIOAjKqOILLnU=";
   };
 
-  cargoHash = "sha256-zeXEA4VL4zxhE6sVusmm3Wn50nGoaEpNS9g2nbs1WNk=";
+  cargoHash = "sha256-QeppJL0oorPRl1i4T0BW0RpBHnXIOGQFszDgh6AF47k=";
 
   nativeBuildInputs = [ installShellFiles ];
 
