From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] simplex-chat-desktop: 7.1.7 -> 7.1.10
Date: Sat, 21 Nov 2026 12:31:32 +0000
Message-ID: <591265.patch.bd3e423c9757@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/bd3e423c97574353bee7aa853a67e78f09232dbe
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121123132.3rR5QBUrV0faLvQEGOLawclgkRh9UsXQF6VerbShsuQ@z>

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
 
