From: "mehlon" <mehlon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] session-desktop: 1.0.5 -> 1.0.6
Date: Sun, 29 Mar 2020 17:05:23 +0000
Message-ID: <83698.patch.82ad46fc86dd@nixpkgs.nixlore.dev>
In-Reply-To: <83698@nixpkgs.nixlore.dev>
References: <83698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83698/commits/82ad46fc86dd8c1bd870f4a2843b32c3b12f9f7c
X-GitHub-Login: mehlon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/session-desktop/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/session-desktop/default.nix b/pkgs/applications/networking/instant-messengers/session-desktop/default.nix
index 3ad6ea3f8480..2759c76956b8 100644
--- a/pkgs/applications/networking/instant-messengers/session-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/session-desktop/default.nix
@@ -5,11 +5,11 @@
 
 let
   pname = "session-messenger-desktop";
-  version = "1.0.5";
+  version = "1.0.6";
   name="${pname}-${version}.AppImage";
   src = fetchurl {
     url = "https://github.com/loki-project/session-desktop/releases/download/v${version}/session-messenger-desktop-linux-x86_64-${version}.AppImage";
-    sha256 = "55c7dcccafda186e5cae681d3256ead38aba58885896a94a4c26e96a334061c6";
+    sha256 = "43abf0d0aedf200c14a853070965142d3fdbe39b26e4186e1814418612f9f8b5";
     name="${pname}-${version}.AppImage";
   };
 
