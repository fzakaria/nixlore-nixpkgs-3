From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] beekeeper-studio: 6.3.5 -> 6.3.7
Date: Sun, 27 Dec 2026 22:14:37 +0000
Message-ID: <608241.patch.37aac41d1f5c@nixpkgs.nixlore.dev>
In-Reply-To: <608241@nixpkgs.nixlore.dev>
References: <608241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608241/commits/37aac41d1f5cbe2056bff41b1f3c3c267a3074f7
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/be/beekeeper-studio/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/be/beekeeper-studio/package.nix b/pkgs/by-name/be/beekeeper-studio/package.nix
index 22c8acd159f5..6b28980bd854 100644
--- a/pkgs/by-name/be/beekeeper-studio/package.nix
+++ b/pkgs/by-name/be/beekeeper-studio/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   pname = "beekeeper-studio";
-  version = "6.3.5";
+  version = "6.3.7";
 
   src =
     let
@@ -58,9 +58,9 @@ stdenv.mkDerivation (finalAttrs: {
     fetchurl {
       url = "https://github.com/beekeeper-studio/beekeeper-studio/releases/download/v${finalAttrs.version}/${asset}";
       hash = selectSystem {
-        x86_64-linux = "sha256-CpNklsnv5XrKI2DNsvYgprvfp91OcprhJTWe1Um4uJc=";
-        aarch64-linux = "sha256-GRqOwRxIjXA/rM6HVq12E10HX7dByRMIYnggyg4FQbs=";
-        aarch64-darwin = "sha256-lixTKoe9nBYPZSllDc/0zs5UrL3sRgq7aKns+OxGUbE=";
+        x86_64-linux = "sha256-3siUUGAGmCsey47I6+JJ2HYBI+tcmveJsMFL1wlWGj8=";
+        aarch64-linux = "sha256-EJ1SZ/qQFGkQhEMhwK+4yVxAixepXFBhbfZXZY2BdJA=";
+        aarch64-darwin = "sha256-M73JpgF6Z+GPvacoqBRcrDZ2qiQ+AT0sEDGYLtysmHg=";
       };
     };
 
