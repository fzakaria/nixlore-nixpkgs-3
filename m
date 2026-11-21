From: "Terry Garcia" <terry@terryg.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] simplex-chat-desktop: 7.1.5 -> 7.1.7
Date: Sat, 21 Nov 2026 12:32:06 +0000
Message-ID: <591265.patch.a9e720dc17b3@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/a9e720dc17b3da4249647edfaa7d5e38e21613e3
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simplex-chat-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/simplex-chat-desktop/package.nix b/pkgs/by-name/si/simplex-chat-desktop/package.nix
index 23128e42da5a..3fb303c03a1e 100644
--- a/pkgs/by-name/si/simplex-chat-desktop/package.nix
+++ b/pkgs/by-name/si/simplex-chat-desktop/package.nix
@@ -7,16 +7,16 @@
 
 let
   pname = "simplex-chat-desktop";
-  version = "7.1.5";
+  version = "7.1.7";
 
   sources = {
     "aarch64-linux" = fetchurl {
       url = "https://github.com/simplex-chat/simplex-chat/releases/download/v${version}/simplex-desktop-aarch64.AppImage";
-      hash = "sha256-jv/XxZLvfwB2n0K8pCDktptQWjDM9yAFJ42WqIGG/Hw=";
+      hash = "sha256-trS6cESQa3V0ITOxv8hJhbJSgBeu2CP3ZbPhf3+9obc=";
     };
     "x86_64-linux" = fetchurl {
       url = "https://github.com/simplex-chat/simplex-chat/releases/download/v${version}/simplex-desktop-x86_64.AppImage";
-      hash = "sha256-vDIWd1ghsNL4tNAqBESHQ8ZHerWkWByuY+H2/HpO7m0=";
+      hash = "sha256-4MPV+3wh9RldDnrsIPjCHVhvwxKY1nTYJioZK96LlMc=";
     };
   };
 
