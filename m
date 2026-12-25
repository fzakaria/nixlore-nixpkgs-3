From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] leviculum: 0.9.0 -> 0.9.1
Date: Fri, 25 Dec 2026 15:57:31 +0000
Message-ID: <607274.patch.aff10e02b680@nixpkgs.nixlore.dev>
In-Reply-To: <607274@nixpkgs.nixlore.dev>
References: <607274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607274/commits/aff10e02b680addcff30ebc8f7d909f40ad840ea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/leviculum/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/le/leviculum/package.nix b/pkgs/by-name/le/leviculum/package.nix
index 59cff11db677..a337c926f611 100644
--- a/pkgs/by-name/le/leviculum/package.nix
+++ b/pkgs/by-name/le/leviculum/package.nix
@@ -11,7 +11,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "leviculum";
-  version = "0.9.0";
+  version = "0.9.1";
   __structuredAttrs = true;
 
   src = fetchFromCodeberg {
@@ -19,10 +19,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     repo = "leviculum";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = false;
-    hash = "sha256-mkYhTvareotglj03jRkcIaj0SN2IBFyioDxQN3Wuu+I=";
+    hash = "sha256-cQOEUgBEfWPc14Y1XKLR9JUBuTR2xyuOsvRhKrVf1Us=";
   };
 
-  cargoHash = "sha256-0LuzJK7I4+WofgSDJZM5ggo5z5TAk7kPJsEjkO7QIHg=";
+  cargoHash = "sha256-pNAT0dgXhZzAbz8wRXeJt1JARIlrbT/Buq4ZJVsx/Os=";
 
   nativeBuildInputs = [
     pkg-config
