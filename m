From: "dev.hell" <devhell@mailfresser.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] profanity: Add "platforms" meta information
Date: Sun, 04 Jan 2015 21:41:53 +0000
Message-ID: <5582.patch.f2faa549d96d@nixpkgs.nixlore.dev>
In-Reply-To: <5582@nixpkgs.nixlore.dev>
References: <5582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5582/commits/f2faa549d96da109d7c982d0e9cbad140ad4fc4b
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/profanity/default.nix          | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/instant-messengers/profanity/default.nix b/pkgs/applications/networking/instant-messengers/profanity/default.nix
index c7c8612b8b6e..b6e78eb7a000 100644
--- a/pkgs/applications/networking/instant-messengers/profanity/default.nix
+++ b/pkgs/applications/networking/instant-messengers/profanity/default.nix
@@ -21,6 +21,7 @@ stdenv.mkDerivation rec {
     '';
     homepage = http://profanity.im/;
     license = stdenv.lib.licenses.gpl3Plus;
+    platforms = stdenv.lib.platforms.linux;
     maintainers = [ stdenv.lib.maintainers.devhell ];
   };
 }
