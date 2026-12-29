From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] meterbridge: remove dead homepage
Date: Tue, 29 Dec 2026 04:37:57 +0000
Message-ID: <608802.patch.11de4eb0efc9@nixpkgs.nixlore.dev>
In-Reply-To: <608802@nixpkgs.nixlore.dev>
References: <608802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608802/commits/11de4eb0efc9d8d8de324095b460174c911450fc
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (DeepSeek V4.1 Flash)
---
 pkgs/by-name/me/meterbridge/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/me/meterbridge/package.nix b/pkgs/by-name/me/meterbridge/package.nix
index ffcfeb7b142d..af7d5f6bc073 100644
--- a/pkgs/by-name/me/meterbridge/package.nix
+++ b/pkgs/by-name/me/meterbridge/package.nix
@@ -33,7 +33,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Various meters (VU, PPM, DPM, JF, SCO) for Jack Audio Connection Kit";
-    homepage = "http://plugin.org.uk/meterbridge/";
     license = lib.licenses.gpl2;
     platforms = lib.platforms.linux;
     maintainers = [ lib.maintainers.nico202 ];
