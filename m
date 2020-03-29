From: "mehlon" <mehlon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] session-desktop: 1.0.6 -> 1.0.7
Date: Sun, 29 Mar 2020 17:05:24 +0000
Message-ID: <83698.patch.dc694801553c@nixpkgs.nixlore.dev>
In-Reply-To: <83698@nixpkgs.nixlore.dev>
References: <83698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83698/commits/dc694801553c3ab355c2dccd0b9ca98fdb61db30
X-GitHub-Login: mehlon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/session-desktop/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/session-desktop/default.nix b/pkgs/applications/networking/instant-messengers/session-desktop/default.nix
index 2759c76956b8..57b3aca86f1d 100644
--- a/pkgs/applications/networking/instant-messengers/session-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/session-desktop/default.nix
@@ -5,11 +5,11 @@
 
 let
   pname = "session-messenger-desktop";
-  version = "1.0.6";
+  version = "1.0.7";
   name="${pname}-${version}.AppImage";
   src = fetchurl {
     url = "https://github.com/loki-project/session-desktop/releases/download/v${version}/session-messenger-desktop-linux-x86_64-${version}.AppImage";
-    sha256 = "43abf0d0aedf200c14a853070965142d3fdbe39b26e4186e1814418612f9f8b5";
+    sha256 = "5d61a66c96dc098458475d4be85c36522866b833ab677cdd060d3bb521852606";
     name="${pname}-${version}.AppImage";
   };
 
