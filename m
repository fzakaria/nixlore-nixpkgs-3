From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pimsync: 0.7.2 -> 0.7.4
Date: Tue, 22 Dec 2026 00:32:50 +0000
Message-ID: <605783.patch.ee825d34a765@nixpkgs.nixlore.dev>
In-Reply-To: <605783@nixpkgs.nixlore.dev>
References: <605783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605783/commits/ee825d34a765bf70013c3d82e689bff449508aa0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pimsync/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/pimsync/package.nix b/pkgs/by-name/pi/pimsync/package.nix
index 3a7fb81fccd0..a8c4803c369d 100644
--- a/pkgs/by-name/pi/pimsync/package.nix
+++ b/pkgs/by-name/pi/pimsync/package.nix
@@ -14,16 +14,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pimsync";
-  version = "0.7.2";
+  version = "0.7.4";
 
   src = fetchFromSourcehut {
     owner = "~whynothugo";
     repo = "pimsync";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ML+AL2C5c11Iv7Z0VwmD8zavj9zg9B+WBI4ygmXvBS4=";
+    hash = "sha256-sPAMb9nkE7aR203NY7BZivfdjKLZ/hQ+I9KQjdjD1RA=";
   };
 
-  cargoHash = "sha256-t0wUyuUWhzT5ZelFe069mXTOKf+XtUbqHQYb+CrURWY=";
+  cargoHash = "sha256-+2yLz4kWr5LofPGrltB4dqnysu2UFTUtB41wppYymIw=";
 
   env.PIMSYNC_VERSION = finalAttrs.version;
 
