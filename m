From: "Dennis Stengele" <dennis@stengele.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bookorbit: 3.13.0 -> 3.14.0
Date: Mon, 28 Dec 2026 21:57:43 +0000
Message-ID: <608683.patch.73187d3cb9f5@nixpkgs.nixlore.dev>
In-Reply-To: <608683@nixpkgs.nixlore.dev>
References: <608683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608683/commits/73187d3cb9f52cec4506ce506fc3cf5200cc7f42
X-GitHub-Login: dstengele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bookorbit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bo/bookorbit/package.nix b/pkgs/by-name/bo/bookorbit/package.nix
index 53f6aec183be..dd702d3983c7 100644
--- a/pkgs/by-name/bo/bookorbit/package.nix
+++ b/pkgs/by-name/bo/bookorbit/package.nix
@@ -16,7 +16,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "bookorbit";
-  version = "3.13.0";
+  version = "3.14.0";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "bookorbit";
     repo = "bookorbit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FTniqwipCsim+AF0cT5dPvKsUFPldui66FW6X4Oh1S0=";
+    hash = "sha256-7EeJ3REEsCYv+soFV6AQJkYBjstUt1aFqdY2m5Mv6oY=";
   };
 
   pnpmWorkspaces = [
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-5J3axHZsGDFgnaJ31Nw50bW/byM92DkUZOGdkd6nAIM=";
+    hash = "sha256-6+rUKWzaYDprL6RC2M103e6OlTrzJv7+tUHcAwKBvu4=";
   };
 
   nativeBuildInputs = [
