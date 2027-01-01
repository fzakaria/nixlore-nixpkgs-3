From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typos: 1.53.0 -> 1.54.0
Date: Fri, 01 Jan 2027 03:42:07 +0000
Message-ID: <610039.patch.2b1811be274e@nixpkgs.nixlore.dev>
In-Reply-To: <610039@nixpkgs.nixlore.dev>
References: <610039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610039/commits/2b1811be274e111465222f2458164316bb402a66
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typos/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ty/typos/package.nix b/pkgs/by-name/ty/typos/package.nix
index a02310c79249..7f43ad4ba9a4 100644
--- a/pkgs/by-name/ty/typos/package.nix
+++ b/pkgs/by-name/ty/typos/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "typos";
-  version = "1.53.0";
+  version = "1.54.0";
 
   src = fetchFromGitHub {
     owner = "crate-ci";
     repo = "typos";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-brEwzHO53L/v0hWup6APZmIIK0bBY5u4qfXXCVaVM7U=";
+    hash = "sha256-ioVCjDxS/mPkl8AnOgFX+HV4LQGc9+ugb1P4uMbVNA4=";
   };
 
-  cargoHash = "sha256-SK4XMI8EVgvyJPU0u3kT4quV/WlwZKA+zcKu6Bzy7mU=";
+  cargoHash = "sha256-WgVjugy017u49POkPfJv4GfDizn3TeSCnXIxHH/z/TA=";
 
   passthru.updateScript = nix-update-script { };
 
