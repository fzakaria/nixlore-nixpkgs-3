From: "ilyamiro" <ilyamiro.work@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/35] ski: 0.7.17 -> 0.7.18
Date: Sat, 31 Oct 2026 20:47:18 +0000
Message-ID: <581531.patch.4dd7d5173281@nixpkgs.nixlore.dev>
In-Reply-To: <581531@nixpkgs.nixlore.dev>
References: <581531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581531/commits/4dd7d517328199df4f02f8b6ad099a47738ef46d
X-GitHub-Login: ilyamiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031204718.8Hztdoqs7DDKD8tOYAaZQWUAKFA21i5ku7dWH6WYRE0@z>

---
 pkgs/by-name/sk/ski/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sk/ski/package.nix b/pkgs/by-name/sk/ski/package.nix
index 52060339e426..84de1bebc5c2 100644
--- a/pkgs/by-name/sk/ski/package.nix
+++ b/pkgs/by-name/sk/ski/package.nix
@@ -50,7 +50,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ski";
-  version = "0.7.17";
+  version = "0.7.18";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -59,10 +59,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "ilyamiro";
     repo = "Ski";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aCNHrTJyUjAkNsHZYBeap4puwd69cPVehtRFapK47cs=";
+    hash = "sha256-1rdJ25T0pbhYQzoCpNd9CjoVP4r5PQxbBckF9Bxoo50=";
   };
 
-  cargoHash = "sha256-ceLn3Rx1kOokbNLYqvQaDLsoiZ5LjYzmzBWmauAVpEU=";
+  cargoHash = "sha256-4no2UfHOif3QiLhW+vmKdAHlEESvKaYWtQIxuYGu6Xo=";
 
   nativeBuildInputs = [
     pkg-config
