From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] livekit-ingress: 1.6.0 -> 1.7.0
Date: Sat, 21 Nov 2026 12:32:32 +0000
Message-ID: <591265.patch.7bf1600696f3@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/7bf1600696f305cba269cbd5180870ae73b34760
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/livekit-ingress/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/livekit-ingress/package.nix b/pkgs/by-name/li/livekit-ingress/package.nix
index 30cd6714c488..58994301f174 100644
--- a/pkgs/by-name/li/livekit-ingress/package.nix
+++ b/pkgs/by-name/li/livekit-ingress/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "livekit-ingress";
-  version = "1.6.0";
+  version = "1.7.0";
 
   src = fetchFromGitHub {
     owner = "livekit";
     repo = "ingress";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rvfBg9i2KlqBDM7GoiU3YzKI/IiocBWM42reAWrag7g=";
+    hash = "sha256-6dmGI8WMCzpbmfIWUHjWal+GsfQq+5hhOB2fkFSm0Sg=";
   };
 
-  vendorHash = "sha256-YKwtohomUS8Z+ssfdhR0yzXKJnwQ9tLFXMirbathDDg=";
+  vendorHash = "sha256-M1yS/gBxg1/P2YF4qgCARiRC9p7abdHQmz7r3X7fzJ4=";
 
   subPackages = [ "cmd/server" ];
 
