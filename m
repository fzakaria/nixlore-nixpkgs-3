From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tomcat9: 9.0.124 -> 9.0.125
Date: Thu, 17 Dec 2026 08:04:17 +0000
Message-ID: <603563.patch.57e0d6118365@nixpkgs.nixlore.dev>
In-Reply-To: <603563@nixpkgs.nixlore.dev>
References: <603563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603563/commits/57e0d6118365c68ac7395d97c3f42f3b00960707
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3357a1efe3b87c39ca853a63896baf4dd487ff79)
---
 pkgs/servers/http/tomcat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/tomcat/default.nix b/pkgs/servers/http/tomcat/default.nix
index 7f0345307787..b731b7561c7b 100644
--- a/pkgs/servers/http/tomcat/default.nix
+++ b/pkgs/servers/http/tomcat/default.nix
@@ -67,8 +67,8 @@ let
 in
 {
   tomcat9 = common {
-    version = "9.0.124";
-    hash = "sha256-8helujEzZ0LXPq+SiuAgIn5o2ndxA79AKhlR872Bfxo=";
+    version = "9.0.125";
+    hash = "sha256-zd6HWjEUyvETjdJMg8yX58SkXSPmlU1xtTj7RgfyEeA=";
   };
 
   tomcat10 = common {
