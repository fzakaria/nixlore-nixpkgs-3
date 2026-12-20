From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simplex-chat-desktop: 7.1.7 -> 7.1.10
Date: Sun, 20 Dec 2026 21:38:04 +0000
Message-ID: <605231.patch.8a3126657b6d@nixpkgs.nixlore.dev>
In-Reply-To: <605231@nixpkgs.nixlore.dev>
References: <605231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605231/commits/8a3126657b6d2c44f083036032703730b1e67f8e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bd3e423c97574353bee7aa853a67e78f09232dbe)
---
 pkgs/by-name/si/simplex-chat-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/simplex-chat-desktop/package.nix b/pkgs/by-name/si/simplex-chat-desktop/package.nix
index 3fb303c03a1e..ffeb31dfaf23 100644
--- a/pkgs/by-name/si/simplex-chat-desktop/package.nix
+++ b/pkgs/by-name/si/simplex-chat-desktop/package.nix
@@ -7,16 +7,16 @@
 
 let
   pname = "simplex-chat-desktop";
-  version = "7.1.7";
+  version = "7.1.10";
 
   sources = {
     "aarch64-linux" = fetchurl {
       url = "https://github.com/simplex-chat/simplex-chat/releases/download/v${version}/simplex-desktop-aarch64.AppImage";
-      hash = "sha256-trS6cESQa3V0ITOxv8hJhbJSgBeu2CP3ZbPhf3+9obc=";
+      hash = "sha256-hR6mc9ixoKRMsbSGhkXNCKgQZXEyn3keKAvakFHt6K0=";
     };
     "x86_64-linux" = fetchurl {
       url = "https://github.com/simplex-chat/simplex-chat/releases/download/v${version}/simplex-desktop-x86_64.AppImage";
-      hash = "sha256-4MPV+3wh9RldDnrsIPjCHVhvwxKY1nTYJioZK96LlMc=";
+      hash = "sha256-hNH+brTinrl8W2NuM6hFLlJgwysynENEdr21vULaaDw=";
     };
   };
 
