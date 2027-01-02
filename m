From: "David Knaack" <davidkna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] starship: 1.28.1 -> 1.28.2
Date: Sat, 02 Jan 2027 09:59:50 +0000
Message-ID: <610501.patch.96c0b75da985@nixpkgs.nixlore.dev>
In-Reply-To: <610501@nixpkgs.nixlore.dev>
References: <610501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610501/commits/96c0b75da9857d220664f1df273dacd1d09b7aea
X-GitHub-Login: davidkna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/starship/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/starship/package.nix b/pkgs/by-name/st/starship/package.nix
index 9a9179304996..727f5338c62b 100644
--- a/pkgs/by-name/st/starship/package.nix
+++ b/pkgs/by-name/st/starship/package.nix
@@ -14,13 +14,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "starship";
-  version = "1.28.1";
+  version = "1.28.2";
 
   src = fetchFromGitHub {
     owner = "starship";
     repo = "starship";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-W4XTvZo9SfHh27HcFdyWoySlqjQLY305W6tLAHkcv+w=";
+    hash = "sha256-Zz4u+4li6oFMzYk4HyNNdi/SnZwsfXigMjrVpj2X8kQ=";
   };
 
   nativeBuildInputs = [
@@ -59,7 +59,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ''
   );
 
-  cargoHash = "sha256-70m+l9ZSwvQa3FRCaj9dB/bnFrzNLp0bGISw2wVJI+Q=";
+  cargoHash = "sha256-+TTNhDI8gQVfAzSyJW9xSowzLF8dc9ODCvxYI7MMSdU=";
 
   nativeCheckInputs = [
     gitMinimal
