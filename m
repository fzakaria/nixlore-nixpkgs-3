From: "Dennis Stengele" <dennis@stengele.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] bookorbit: 3.13.0 -> 3.14.0
Date: Sat, 02 Jan 2027 14:49:52 +0000
Message-ID: <610647.patch.6280b6f8097d@nixpkgs.nixlore.dev>
In-Reply-To: <610647@nixpkgs.nixlore.dev>
References: <610647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610647/commits/6280b6f8097d0e4eb8ec89093585158c4b682b27
X-GitHub-Login: iv-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 73187d3cb9f52cec4506ce506fc3cf5200cc7f42)
---
 pkgs/by-name/bo/bookorbit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bo/bookorbit/package.nix b/pkgs/by-name/bo/bookorbit/package.nix
index 599a3385c8b0..ea8b668fa010 100644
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
