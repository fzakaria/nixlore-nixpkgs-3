From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.fontconfig-default-fonts: re-add twitter-color-emoji
Date: Tue, 29 Oct 2019 21:40:39 +0000
Message-ID: <72272.patch.06590affe23d@nixpkgs.nixlore.dev>
In-Reply-To: <72272@nixpkgs.nixlore.dev>
References: <72272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72272/commits/06590affe23decd5901e24e89b4e32ab91365572
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/fontconfig-default-fonts.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/fontconfig-default-fonts.nix b/nixos/tests/fontconfig-default-fonts.nix
index ed567aee215f..1991cec92189 100644
--- a/nixos/tests/fontconfig-default-fonts.nix
+++ b/nixos/tests/fontconfig-default-fonts.nix
@@ -7,7 +7,7 @@ import ./make-test.nix ({ lib, ... }:
     fonts.fonts = with pkgs; [
       noto-fonts-emoji
       cantarell-fonts
-      #twitter-color-emoji # Can't be generated with Python 3 version of nototools
+      twitter-color-emoji
       source-code-pro
       gentium
     ];
