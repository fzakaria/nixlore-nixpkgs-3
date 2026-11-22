From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rutorrent: 5.3.22 -> 5.3.29
Date: Sun, 22 Nov 2026 21:12:08 +0000
Message-ID: <591854.patch.4b2aa3faea70@nixpkgs.nixlore.dev>
In-Reply-To: <591854@nixpkgs.nixlore.dev>
References: <591854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591854/commits/4b2aa3faea7063d2a82fbac212e1a8d45315cd35
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rutorrent/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ru/rutorrent/package.nix b/pkgs/by-name/ru/rutorrent/package.nix
index 541b4227f14e..b8029eb31772 100644
--- a/pkgs/by-name/ru/rutorrent/package.nix
+++ b/pkgs/by-name/ru/rutorrent/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rutorrent";
-  version = "5.3.22";
+  version = "5.3.29";
 
   src = fetchFromGitHub {
     owner = "Novik";
     repo = "ruTorrent";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-I8yQZ1EdevEMWBqBZf1C+5YquJsr34SoQCHadHlMmgo=";
+    hash = "sha256-AkThpNnTbXZVCBOtR9hM76II4WI6xBh5EJXBRKXFoA8=";
   };
 
   installPhase = ''
