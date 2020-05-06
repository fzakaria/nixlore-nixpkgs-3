From: "Mitsuhiro Nakamura" <m.nacamura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/19] themix-{gui,theme-oomox}: fix license
Date: Wed, 06 May 2020 04:52:46 +0000
Message-ID: <87054.patch.ba0f0b12c8ab@nixpkgs.nixlore.dev>
In-Reply-To: <87054@nixpkgs.nixlore.dev>
References: <87054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87054/commits/ba0f0b12c8abbb85a8209f75fdbe68890c2cc5d7
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/themix/gui/unwrapped.nix       | 2 +-
 pkgs/applications/misc/themix/theme-oomox/default.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/themix/gui/unwrapped.nix b/pkgs/applications/misc/themix/gui/unwrapped.nix
index a01028a97e05..31e07d1145a3 100644
--- a/pkgs/applications/misc/themix/gui/unwrapped.nix
+++ b/pkgs/applications/misc/themix/gui/unwrapped.nix
@@ -57,7 +57,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Plugin-based theme designer GUI for desktop/console environments";
     homepage = "https://github.com/themix-project/oomox";
-    license = licenses.gpl3;
+    license = licenses.gpl3Only;
     maintainers = with maintainers; [ mnacamura ];
     platforms = platforms.linux;
   };
diff --git a/pkgs/applications/misc/themix/theme-oomox/default.nix b/pkgs/applications/misc/themix/theme-oomox/default.nix
index f726e5e12cd3..d1d11489061e 100644
--- a/pkgs/applications/misc/themix/theme-oomox/default.nix
+++ b/pkgs/applications/misc/themix/theme-oomox/default.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Oomox theme plugin for Themix GUI designer";
     homepage = "https://github.com/themix-project/oomox";
-    license = licenses.gpl3;
+    license = licenses.gpl3Only;
     maintainers = with maintainers; [ mnacamura ];
     platforms = platforms.linux;
   };
