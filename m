From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] browsers: 1.0.4 -> 1.0.8
Date: Wed, 16 Dec 2026 20:04:48 +0000
Message-ID: <603388.patch.60e83d93bd18@nixpkgs.nixlore.dev>
In-Reply-To: <603388@nixpkgs.nixlore.dev>
References: <603388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603388/commits/60e83d93bd182f068d9632d2bb1d28ce4da51247
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/browsers/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/br/browsers/package.nix b/pkgs/by-name/br/browsers/package.nix
index 550dafecef20..15eaa544c0f0 100644
--- a/pkgs/by-name/br/browsers/package.nix
+++ b/pkgs/by-name/br/browsers/package.nix
@@ -34,16 +34,16 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "browsers";
-  version = "1.0.4";
+  version = "1.0.8";
 
   src = fetchFromGitHub {
     owner = "Browsers-software";
     repo = "browsers";
     tag = finalAttrs.version;
-    hash = "sha256-iVSo5slEFBj1I0IfvckE+cQagADh3ynTYVSIj3C7oPY=";
+    hash = "sha256-xIg6TVjXNvdPa3UeyC5cLOdMYvRL0jFbXcg06LORaSo=";
   };
 
-  cargoHash = "sha256-DZN0CmSO12USbSbpzM4yw/8Qvkb/4jXnv26wD9vt13E=";
+  cargoHash = "sha256-L1GdtXTidPXdWpa3sbDp0U/Q9VvotEeC0XVhJcDIDiA=";
 
   nativeBuildInputs = [
     pkg-config
