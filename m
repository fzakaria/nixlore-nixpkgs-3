From: "Shiphan" <140245703+Shiphan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] fontc: 1.0.0 -> 2.0.1
Date: Wed, 09 Sep 2026 07:56:16 +0000
Message-ID: <561525.patch.3987941934a5@nixpkgs.nixlore.dev>
In-Reply-To: <561525@nixpkgs.nixlore.dev>
References: <561525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561525/commits/3987941934a5b82888c97f9f981278620fe45625
X-GitHub-Login: Shiphan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260909075616.3TLczY8CRSOLB2riNa1zFa75xYeZBPDLKY9TD724tIg@z>

---
 pkgs/by-name/fo/fontc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/fontc/package.nix b/pkgs/by-name/fo/fontc/package.nix
index 1a696a3feedb..09392c591ec0 100644
--- a/pkgs/by-name/fo/fontc/package.nix
+++ b/pkgs/by-name/fo/fontc/package.nix
@@ -7,17 +7,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fontc";
-  version = "1.0.0";
+  version = "2.0.1";
 
   src = fetchFromGitHub {
     owner = "googlefonts";
     repo = "fontc";
     tag = "fontc-v${finalAttrs.version}";
-    hash = "sha256-cFvs5ArYiL8lS2ivqs0XF7wga/U8WufXhkUp0i16CYM=";
+    hash = "sha256-j4kgJDNvxASJjPofaPbqa8tzJWcsQ9tKZnmS5Pg7NhY=";
   };
   buildAndTestSubdir = "fontc";
 
-  cargoHash = "sha256-xC+uQmVR9sDhmQXOX7DMFCif7KjSFpKGpXq/koTOHvw=";
+  cargoHash = "sha256-BZ4XhpJXkjYIW9nM4CAiIkI5kVRiXYu3jPPovidyfvc=";
 
   passthru.updateScript = nix-update-script {
     extraArgs = [
