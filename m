From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inputplumber: 0.86.0 -> 0.86.1
Date: Sat, 19 Dec 2026 07:08:12 +0000
Message-ID: <604545.patch.26494061f235@nixpkgs.nixlore.dev>
In-Reply-To: <604545@nixpkgs.nixlore.dev>
References: <604545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604545/commits/26494061f235667d2bac6e96234408cd7ab4e900
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inputplumber/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/inputplumber/package.nix b/pkgs/by-name/in/inputplumber/package.nix
index 917b5c62147d..18448874ae04 100644
--- a/pkgs/by-name/in/inputplumber/package.nix
+++ b/pkgs/by-name/in/inputplumber/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "inputplumber";
-  version = "0.86.0";
+  version = "0.86.1";
 
   src = fetchFromGitHub {
     owner = "ShadowBlip";
     repo = "InputPlumber";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nkcvqoexmw6ax3pLJJVDB0lhNbg9OVuqKahOJy0Y+PU=";
+    hash = "sha256-zfNaKH9gv9J5ZRDt+aqELiLbiURq2xLqsVBUVVlQtqw=";
   };
 
-  cargoHash = "sha256-K9JF6ZhLFxeZBYu8KMjeNp75/UL74FDQVSyfrjrjty0=";
+  cargoHash = "sha256-fhh6h7t5WRG+J0bdW2fzw1GIIdHn3SwpL4bNlCZBHE0=";
 
   nativeBuildInputs = [
     pkg-config
