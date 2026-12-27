From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] srt-to-vtt-cl: fix version
Date: Sun, 27 Dec 2026 02:10:33 +0000
Message-ID: <607858.patch.e208286a4b28@nixpkgs.nixlore.dev>
In-Reply-To: <607858@nixpkgs.nixlore.dev>
References: <607858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607858/commits/e208286a4b283f5d03d0bc5438026e65c2f46f08
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sr/srt-to-vtt-cl/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sr/srt-to-vtt-cl/package.nix b/pkgs/by-name/sr/srt-to-vtt-cl/package.nix
index 805e2b0d0071..a38d1bc8a9cc 100644
--- a/pkgs/by-name/sr/srt-to-vtt-cl/package.nix
+++ b/pkgs/by-name/sr/srt-to-vtt-cl/package.nix
@@ -6,7 +6,7 @@
 
 stdenv.mkDerivation {
   pname = "srt-to-vtt-cl";
-  version = "unstable-2019-01-03";
+  version = "1.2.0-unstable-2019-01-03";
 
   src = fetchFromGitHub {
     owner = "nwoltman";
