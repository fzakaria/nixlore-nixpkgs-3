From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stardust-xr-non-spatial-input: 0.52.0 -> 0.53.0
Date: Tue, 22 Dec 2026 18:12:49 +0000
Message-ID: <606052.patch.f4f4245e56c7@nixpkgs.nixlore.dev>
In-Reply-To: <606052@nixpkgs.nixlore.dev>
References: <606052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606052/commits/f4f4245e56c7096dd0ead94443c9c2cb7b552c6b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stardust-xr-non-spatial-input/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stardust-xr-non-spatial-input/package.nix b/pkgs/by-name/st/stardust-xr-non-spatial-input/package.nix
index 1473d6678df5..b9a9d040ca6a 100644
--- a/pkgs/by-name/st/stardust-xr-non-spatial-input/package.nix
+++ b/pkgs/by-name/st/stardust-xr-non-spatial-input/package.nix
@@ -19,16 +19,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stardust-xr-non-spatial-input";
-  version = "0.52.0";
+  version = "0.53.0";
 
   src = fetchFromGitHub {
     owner = "stardustxr";
     repo = "non-spatial-input";
     tag = finalAttrs.version;
-    hash = "sha256-VOaZzz3XIpyOSzBqI5+TUe1vJtKxGXUFomU7wTyBxnE=";
+    hash = "sha256-H8ZPuGQdKe3KBemGzyUY9TlviSrNbOXjM+vV8jhGNOw=";
   };
 
-  cargoHash = "sha256-jXtFBKli3R8IA+nyQIsik/V+WcevV+ReB/6X6XeuETg=";
+  cargoHash = "sha256-9fGo7D+LqPQyYWr0maFzBL8QNaZvEikO1B2WQ8fE+Iw=";
 
   __structuredAttrs = true;
   nativeBuildInputs = [
