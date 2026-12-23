From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stardust-xr-gravity: 0.52.0 -> 0.53.0
Date: Wed, 23 Dec 2026 21:22:44 +0000
Message-ID: <606644.patch.b96fddc7a800@nixpkgs.nixlore.dev>
In-Reply-To: <606644@nixpkgs.nixlore.dev>
References: <606644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606644/commits/b96fddc7a8007aa41487152b950c636a4e4b7f2c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stardust-xr-gravity/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stardust-xr-gravity/package.nix b/pkgs/by-name/st/stardust-xr-gravity/package.nix
index 63eadbb0f989..672f773941ea 100644
--- a/pkgs/by-name/st/stardust-xr-gravity/package.nix
+++ b/pkgs/by-name/st/stardust-xr-gravity/package.nix
@@ -7,18 +7,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stardust-xr-gravity";
-  version = "0.52.0";
+  version = "0.53.0";
 
   src = fetchFromGitHub {
     owner = "stardustxr";
     repo = "gravity";
     tag = finalAttrs.version;
-    hash = "sha256-+AJZILI157bo2otxm3Plftgk4AsGZiajvOcKmzJxFy8=";
+    hash = "sha256-Vvw5trnMREdWCzYWHFgKgGEKJAgRGxMjcLaGqF84m1Q=";
   };
 
   __structuredAttrs = true;
 
-  cargoHash = "sha256-ykhRbPOftWVo2jN22cwMppSnxFus7ac1uKZBm5cFRpQ=";
+  cargoHash = "sha256-j88uoIFH4zO9wYfkPKnbBp3n8vSoWmt0Dst+U+Zq0Zc=";
 
   passthru.updateScript = nix-update-script { };
 
