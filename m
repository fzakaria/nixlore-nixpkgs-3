From: "David Knaack" <davidkna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] starship: 1.28.0 -> 1.28.1
Date: Sat, 19 Dec 2026 17:44:45 +0000
Message-ID: <604742.patch.5c7637a5993e@nixpkgs.nixlore.dev>
In-Reply-To: <604742@nixpkgs.nixlore.dev>
References: <604742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604742/commits/5c7637a5993e5a67d5d31bdcf801c1b2ec6e7c44
X-GitHub-Login: davidkna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/starship/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/starship/package.nix b/pkgs/by-name/st/starship/package.nix
index ecd25244eb89..9a9179304996 100644
--- a/pkgs/by-name/st/starship/package.nix
+++ b/pkgs/by-name/st/starship/package.nix
@@ -14,13 +14,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "starship";
-  version = "1.28.0";
+  version = "1.28.1";
 
   src = fetchFromGitHub {
     owner = "starship";
     repo = "starship";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-T9jsLabtKJlU4fJgbAyozN81iV9kUSmqFXsYXOpnqEI=";
+    hash = "sha256-W4XTvZo9SfHh27HcFdyWoySlqjQLY305W6tLAHkcv+w=";
   };
 
   nativeBuildInputs = [
@@ -59,7 +59,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ''
   );
 
-  cargoHash = "sha256-JaybKwuF/XlJn9kckEgcs7uYhFUrsG6a2tAC+n4PvS4=";
+  cargoHash = "sha256-70m+l9ZSwvQa3FRCaj9dB/bnFrzNLp0bGISw2wVJI+Q=";
 
   nativeCheckInputs = [
     gitMinimal
