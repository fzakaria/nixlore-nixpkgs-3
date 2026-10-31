From: "ilyamiro" <ilyamiro.work@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/36] ski: 0.7.18 -> 0.8.0
Date: Sat, 31 Oct 2026 20:47:19 +0000
Message-ID: <581531.patch.e4828092d21d@nixpkgs.nixlore.dev>
In-Reply-To: <581531@nixpkgs.nixlore.dev>
References: <581531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581531/commits/e4828092d21de14a60db2ad3429b895762e11e53
X-GitHub-Login: ilyamiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031204719.ZEzf6giOGdVp0mdWYch2UuwpKqLARJu1mkZ_f86bPBA@z>

---
 pkgs/by-name/sk/ski/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sk/ski/package.nix b/pkgs/by-name/sk/ski/package.nix
index 84de1bebc5c2..5b7fbb75cafd 100644
--- a/pkgs/by-name/sk/ski/package.nix
+++ b/pkgs/by-name/sk/ski/package.nix
@@ -50,7 +50,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ski";
-  version = "0.7.18";
+  version = "0.8.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -59,10 +59,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "ilyamiro";
     repo = "Ski";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1rdJ25T0pbhYQzoCpNd9CjoVP4r5PQxbBckF9Bxoo50=";
+    hash = "sha256-wL6sZQmWbhitGQl6ZL22GC7VKG1UynJ2i5oX+my0doQ=";
   };
 
-  cargoHash = "sha256-4no2UfHOif3QiLhW+vmKdAHlEESvKaYWtQIxuYGu6Xo=";
+  cargoHash = "sha256-Cthz4574y3XVFgY4wj4je38WBo2EauJAaEcy3UXj9LY=";
 
   nativeBuildInputs = [
     pkg-config
