From: "Yifei Sun" <ysun@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stump: 0.1.14 -> 0.1.16
Date: Fri, 18 Dec 2026 10:03:33 +0000
Message-ID: <604132.patch.67ce8745afab@nixpkgs.nixlore.dev>
In-Reply-To: <604132@nixpkgs.nixlore.dev>
References: <604132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604132/commits/67ce8745afab2058858b56e08f003743f3515737
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/stumpapp/stump/compare/v0.1.14...v0.1.16
---
 pkgs/by-name/st/stump/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stump/package.nix b/pkgs/by-name/st/stump/package.nix
index 038e52763e94..c4a45f574d19 100644
--- a/pkgs/by-name/st/stump/package.nix
+++ b/pkgs/by-name/st/stump/package.nix
@@ -24,13 +24,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stump";
-  version = "0.1.14";
+  version = "0.1.16";
 
   src = fetchFromGitHub {
     owner = "stumpapp";
     repo = "stump";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EkQId7cnqG0LGntwy8rEbrkPfqduGbD9VqlhGWsLuwk=";
+    hash = "sha256-kZE0Q/AUOQfgOAB0iWw0TLm+wAP3L6IVl+lSTFVa15k=";
   };
 
   frontend = stdenv.mkDerivation {
@@ -64,7 +64,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   __structuredAttrs = true;
 
-  cargoHash = "sha256-Ht7dueO7J7TAnMZnK0P36oDBlJYiTpKfJixq4ptCXJw=";
+  cargoHash = "sha256-qOex4LxlBuh8auit7Wx/CuO21HKNULgDeXIuYpZeyJI=";
 
   cargoBuildFlags = [
     "--package"
