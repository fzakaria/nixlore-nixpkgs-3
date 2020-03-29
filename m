From: "mehlon" <mehlon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] session-desktop: 1.0.7 -> 1.0.8
Date: Sun, 29 Mar 2020 17:05:25 +0000
Message-ID: <83698.patch.72a674fe5356@nixpkgs.nixlore.dev>
In-Reply-To: <83698@nixpkgs.nixlore.dev>
References: <83698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83698/commits/72a674fe53560811578c6e0813bde6990e7e1e1c
X-GitHub-Login: mehlon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/session-desktop/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/session-desktop/default.nix b/pkgs/applications/networking/instant-messengers/session-desktop/default.nix
index 57b3aca86f1d..b214a8ad235e 100644
--- a/pkgs/applications/networking/instant-messengers/session-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/session-desktop/default.nix
@@ -5,11 +5,11 @@
 
 let
   pname = "session-messenger-desktop";
-  version = "1.0.7";
+  version = "1.0.8";
   name="${pname}-${version}.AppImage";
   src = fetchurl {
     url = "https://github.com/loki-project/session-desktop/releases/download/v${version}/session-messenger-desktop-linux-x86_64-${version}.AppImage";
-    sha256 = "5d61a66c96dc098458475d4be85c36522866b833ab677cdd060d3bb521852606";
+    sha256 = "923774ad431f9cef689df417a9f48109711b1c8235f34bd335cc4f6244fe9afc";
     name="${pname}-${version}.AppImage";
   };
 
