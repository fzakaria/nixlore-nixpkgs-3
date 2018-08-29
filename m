From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] compton-git: 2018-05-21 -> 2018-08-14
Date: Wed, 29 Aug 2018 02:37:07 +0000
Message-ID: <45729.patch.1173bde56fa6@nixpkgs.nixlore.dev>
In-Reply-To: <45729@nixpkgs.nixlore.dev>
References: <45729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45729/commits/1173bde56fa640eabd8b350f8fdef64e2c13ad51
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/compton/git.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/window-managers/compton/git.nix b/pkgs/applications/window-managers/compton/git.nix
index 90ae043fba32..89be02bf9e61 100644
--- a/pkgs/applications/window-managers/compton/git.nix
+++ b/pkgs/applications/window-managers/compton/git.nix
@@ -5,13 +5,13 @@
 
 stdenv.mkDerivation rec {
   name = "compton-git-${version}";
-  version = "2018-05-21";
+  version = "2018-08-14";
 
   src = fetchFromGitHub {
     owner  = "yshui";
     repo   = "compton";
-    rev    = "9b24550814b7c69065f90039b0a5d0a2281b9f81";
-    sha256 = "09nn0q9lgv59chfxljips0n8vnwwxi1yz6hmcsiggsl3zvpabpxl";
+    rev    = "cac8094ce12cd40706fb48f9ab35354d9ee7c48f";
+    sha256 = "0qif3nx8vszlr06bixasna13pzfaikp86xax9miwnba50517y7v5";
   };
 
   nativeBuildInputs = [
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
       additional features, such as additional effects, and a fork at a
       well-defined and proper place.
     '';
-    maintainers = [ maintainers.ertes maintainers.twey ];
+    maintainers = with maintainers; [ ertes enzime twey ];
     platforms = platforms.linux;
   };
 }
