From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kicad-testing: 10.0-2026-12-15 -> 10.0-2026-12-22
Date: Tue, 01 Dec 2026 04:41:09 +0000
Message-ID: <595941.patch.b8fd9721dd62@nixpkgs.nixlore.dev>
In-Reply-To: <595941@nixpkgs.nixlore.dev>
References: <595941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595941/commits/b8fd9721dd620ed8991f9545076d7df66d28adfe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kicad/versions.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ki/kicad/versions.nix b/pkgs/by-name/ki/kicad/versions.nix
index 80098ba0e5d9..8eb51ba26484 100644
--- a/pkgs/by-name/ki/kicad/versions.nix
+++ b/pkgs/by-name/ki/kicad/versions.nix
@@ -25,14 +25,14 @@
   };
   "kicad-testing" = {
     kicadVersion = {
-      version = "10.0-2026-12-15";
+      version = "10.0-2026-12-22";
       src = {
-        rev = "04bc6739bee6beb625473a42311294076838bcb3";
-        sha256 = "0mn8g7y6pggbynbhkghs5wrg6mpzp0d13jzq7hg3aq2v1n02k24y";
+        rev = "b9775b21bb0d47c5a59ef225b533082404bf038f";
+        sha256 = "1shq6kxk2kr54pafw4r8crjlxa7hsphngb8d3ymkmjr2mvk25gvm";
       };
     };
     libVersion = {
-      version = "10.0-2026-12-15";
+      version = "10.0-2026-12-22";
       libSources = {
         symbols.rev = "9cadaba5b0e1e2cb930d345b04ff95c14cea961d";
         symbols.sha256 = "1w41y51znq0dqvvl6hknvc1bmr1whf0q3lhyih97zm49nmvz410v";
