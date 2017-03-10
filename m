From: "Marti Serra" <marti.serra.coscollano@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] changed clementine.ipod default from true to false
Date: Fri, 10 Mar 2017 22:28:49 +0000
Message-ID: <23730.patch.510983c09bb3@nixpkgs.nixlore.dev>
In-Reply-To: <23730@nixpkgs.nixlore.dev>
References: <23730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23730/commits/510983c09bb3dde32deedb21c8375deb0c75239b
X-GitHub-Login: xvapx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/clementine/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/clementine/default.nix b/pkgs/applications/audio/clementine/default.nix
index e4290758373a..78841da46c59 100644
--- a/pkgs/applications/audio/clementine/default.nix
+++ b/pkgs/applications/audio/clementine/default.nix
@@ -5,7 +5,7 @@
 
 let
   withSpotify = config.clementine.spotify or false;
-  withIpod = config.clementine.ipod or true;
+  withIpod = config.clementine.ipod or false;
   withMTP = config.clementine.mtp or true;
   withCD = config.clementine.cd or true;
   withCloud = config.clementine.cloud or true;
