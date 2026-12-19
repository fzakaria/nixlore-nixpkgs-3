From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azahar: 2127.1 -> 2127.1.1
Date: Sat, 19 Dec 2026 06:39:50 +0000
Message-ID: <604543.patch.4f71cc903472@nixpkgs.nixlore.dev>
In-Reply-To: <604543@nixpkgs.nixlore.dev>
References: <604543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604543/commits/4f71cc9034727ae738c53379320d1c2d7e128230
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azahar/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/az/azahar/package.nix b/pkgs/by-name/az/azahar/package.nix
index 9c8dd6233a29..7d0838eada43 100644
--- a/pkgs/by-name/az/azahar/package.nix
+++ b/pkgs/by-name/az/azahar/package.nix
@@ -62,7 +62,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "azahar";
-  version = "2127.1";
+  version = "2127.1.1";
 
   src = fetchFromGitHub {
     owner = "azahar-emu";
@@ -75,7 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
       echo "${finalAttrs.version}" > "$out/GIT-TAG"
       git -C "$out" rev-parse HEAD > "$out/GIT-COMMIT"
     '';
-    hash = "sha256-et6TElQwa1ZJpEOc+NYsiCMcYLohmzwxicF5EJM+TUo=";
+    hash = "sha256-2oxicrbaGOvJ7nANP8E0dn36iBvufzPByhxL8yKRgvg=";
   };
 
   patches = [ ./quartzcore.patch ];
