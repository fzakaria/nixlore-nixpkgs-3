From: "Joshua Fern" <JoshuaFern@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] adjust meta.homepage
Date: Wed, 22 Apr 2020 02:37:55 +0000
Message-ID: <85744.patch.a0f6269c3ed0@nixpkgs.nixlore.dev>
In-Reply-To: <85744@nixpkgs.nixlore.dev>
References: <85744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85744/commits/a0f6269c3ed091c1619cf9a2e1b4197ec5506bb0
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The official website wasn't ready until recently.

Co-Authored-By: Louis Bettens <lourkeur@users.noreply.github.com>
---
 pkgs/misc/emulators/dosbox-staging/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/emulators/dosbox-staging/default.nix b/pkgs/misc/emulators/dosbox-staging/default.nix
index 1e238012e033..9bd70ceb0c8e 100644
--- a/pkgs/misc/emulators/dosbox-staging/default.nix
+++ b/pkgs/misc/emulators/dosbox-staging/default.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
 
   meta = with stdenv.lib; {
     description = "A modernized DOS emulator";
-    homepage = "https://github.com/dreamer/dosbox-staging";
+    homepage = "https://dosbox-staging.github.io/";
     license = licenses.gpl2;
     maintainers = with maintainers; [ joshuafern ];
     platforms = platforms.unix;
