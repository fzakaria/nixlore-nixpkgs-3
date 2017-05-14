From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fixup! diary: init at 0.3
Date: Sun, 14 May 2017 16:06:39 +0000
Message-ID: <25783.patch.41aa7971ee93@nixpkgs.nixlore.dev>
In-Reply-To: <25783@nixpkgs.nixlore.dev>
References: <25783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25783/commits/41aa7971ee933fdf0ab34d1b4ef65a53c2412ef5
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/diary/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/diary/default.nix b/pkgs/applications/misc/diary/default.nix
index da8e66eb2b9e..4a53181278a4 100644
--- a/pkgs/applications/misc/diary/default.nix
+++ b/pkgs/applications/misc/diary/default.nix
@@ -24,6 +24,6 @@ stdenv.mkDerivation rec {
     description = "Simple CLI diary";
     license = stdenv.lib.licenses.mit;
     maintainers = [ stdenv.lib.maintainers.matthiasbeyer ];
-    platforms = with stdenv.lib.platforms; linux;
+    platforms = stdenv.lib.platforms.linux;
   };
 }
