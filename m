From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kicad-testing-small: 10.0-2026-12-15 -> 10.0-2026-12-25
Date: Sun, 27 Dec 2026 15:17:07 +0000
Message-ID: <608095.patch.f9d555310032@nixpkgs.nixlore.dev>
In-Reply-To: <608095@nixpkgs.nixlore.dev>
References: <608095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608095/commits/f9d555310032218999f41a589559a0f1b6528f6c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kicad/versions.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ki/kicad/versions.nix b/pkgs/by-name/ki/kicad/versions.nix
index 80098ba0e5d9..2f2559dabf96 100644
--- a/pkgs/by-name/ki/kicad/versions.nix
+++ b/pkgs/by-name/ki/kicad/versions.nix
@@ -25,14 +25,14 @@
   };
   "kicad-testing" = {
     kicadVersion = {
-      version = "10.0-2026-12-15";
+      version = "10.0-2026-12-25";
       src = {
-        rev = "04bc6739bee6beb625473a42311294076838bcb3";
-        sha256 = "0mn8g7y6pggbynbhkghs5wrg6mpzp0d13jzq7hg3aq2v1n02k24y";
+        rev = "cb33f06c1a9e3372fae591cd3ed395fade159379";
+        sha256 = "0gafl5bcw6i0ydqcmawrmgqw18s5p9jgahdbbf2qwlmacfr4675y";
       };
     };
     libVersion = {
-      version = "10.0-2026-12-15";
+      version = "10.0-2026-12-25";
       libSources = {
         symbols.rev = "9cadaba5b0e1e2cb930d345b04ff95c14cea961d";
         symbols.sha256 = "1w41y51znq0dqvvl6hknvc1bmr1whf0q3lhyih97zm49nmvz410v";
