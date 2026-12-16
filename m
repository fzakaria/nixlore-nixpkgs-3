From: "Terry Garcia" <terry@terryg.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simplex-chat-desktop: 7.1.5 -> 7.1.7
Date: Wed, 16 Dec 2026 18:35:12 +0000
Message-ID: <603335.patch.93455f94d83e@nixpkgs.nixlore.dev>
In-Reply-To: <603335@nixpkgs.nixlore.dev>
References: <603335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603335/commits/93455f94d83e8b7c988789f96bf436731fff8ae9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a9e720dc17b3da4249647edfaa7d5e38e21613e3)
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
 
