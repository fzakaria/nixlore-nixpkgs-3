From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] telegram-desktop: 7.5.3 -> 7.5.4
Date: Tue, 22 Dec 2026 19:44:11 +0000
Message-ID: <606092.patch.efb58c3656ca@nixpkgs.nixlore.dev>
In-Reply-To: <606092@nixpkgs.nixlore.dev>
References: <606092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606092/commits/efb58c3656caafb0d4d39e21b30af66eb82d6678
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/telegramdesktop/tdesktop/compare/v7.5.3...v7.5.4

Changelog: https://github.com/telegramdesktop/tdesktop/releases/tag/v7.5.4
---
 .../telegram/telegram-desktop/unwrapped.nix                 | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
index 30d432f21b20..33c5c10640c0 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
@@ -58,14 +58,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "telegram-desktop-unwrapped";
-  version = "7.5.3";
+  version = "7.5.4";
 
   src = fetchFromGitHub {
     owner = "telegramdesktop";
     repo = "tdesktop";
     rev = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-/Kc6dHcjPkqWPBQZXca78bcSANC2BXY+Jcw3/pM4H9M=";
+    hash = "sha256-vOXTihFfhmasCY24KZi+3meZ2Y278gE2X8MeW0LdU/I=";
   };
 
   patches = [
@@ -81,7 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
       src
       cargoRoot
       ;
-    hash = "sha256-NAjFvRuwebJ3sWVNhnEfyzBa3i8MTFG3lHJ7f3Keqb4=";
+    hash = "sha256-LTUfEx0W4Zse7n8Yuvo6M8xz1qaw138JEifl5MsBbfI=";
   };
 
   postPatch = ''
