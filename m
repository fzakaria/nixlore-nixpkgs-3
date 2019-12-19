From: "skykanin" <3789764+skykanin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fix spacing
Date: Thu, 19 Dec 2019 19:25:34 +0000
Message-ID: <76057.patch.8d5365677b7d@nixpkgs.nixlore.dev>
In-Reply-To: <76057@nixpkgs.nixlore.dev>
References: <76057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76057/commits/8d5365677b7dbfc22f6e3c79aa381b07ffeff2c1
X-GitHub-Login: skykanin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/instant-messengers/discord/base.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/base.nix b/pkgs/applications/networking/instant-messengers/discord/base.nix
index 4225e037e7fa..6e4a914ecb0e 100644
--- a/pkgs/applications/networking/instant-messengers/discord/base.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/base.nix
@@ -48,7 +48,7 @@ in stdenv.mkDerivation rec {
     inherit desktopName;
     genericName = meta.description;
     categories = "Network;InstantMessaging;";
-    mimeType="x-scheme-handler/discord";
+    mimeType = "x-scheme-handler/discord";
   };
 
   meta = with stdenv.lib; {
