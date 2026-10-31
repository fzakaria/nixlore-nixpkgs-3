From: "ilyamiro" <ilyamiro.work@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/28] ski: 0.6.3 -> 0.6.4
Date: Sat, 31 Oct 2026 20:46:59 +0000
Message-ID: <581531.patch.4d0759aab6a9@nixpkgs.nixlore.dev>
In-Reply-To: <581531@nixpkgs.nixlore.dev>
References: <581531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581531/commits/4d0759aab6a9c55871b6dd800cda98eb167f2df5
X-GitHub-Login: ilyamiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031204659.Yt_OHijiwXF6mCjsy0lB39Si-upt-W6tyiwTyvc2ZWk@z>

---
 pkgs/by-name/sk/ski/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sk/ski/package.nix b/pkgs/by-name/sk/ski/package.nix
index 977778f5fbc4..e4a947bcc257 100644
--- a/pkgs/by-name/sk/ski/package.nix
+++ b/pkgs/by-name/sk/ski/package.nix
@@ -46,7 +46,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ski";
-  version = "0.6.3";
+  version = "0.6.4";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -55,10 +55,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "ilyamiro";
     repo = "Ski";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7nAykhGR3SjGGIGRyC8oYH4vCv3EE+9eX8EY5h4Zpho=";
+    hash = "sha256-TxyzQyWYI41j+X8CYpCrgbWVHJv227wSNJndLOLTSdI=";
   };
 
-  cargoHash = "sha256-c4c7bxNz8i4msQ/eWQGKstOk8l6xPpqC/v6N+IpJM4Q=";
+  cargoHash = "sha256-tjnTu8JtYhnuMIydwvW2eo7CmPjjvB1UJYMpE3wPfMA=";
 
   nativeBuildInputs = [
     pkg-config
