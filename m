From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sound-of-sorting: correct unstable version format
Date: Mon, 06 Mar 2017 10:17:01 +0000
Message-ID: <23549.patch.d4299e34236d@nixpkgs.nixlore.dev>
In-Reply-To: <23549@nixpkgs.nixlore.dev>
References: <23549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23549/commits/d4299e34236d65161db1d7ac0f40abfe39be0cd4
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/sound-of-sorting/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/sound-of-sorting/default.nix b/pkgs/misc/sound-of-sorting/default.nix
index 9d7de30f6d22..6db3b44b6866 100644
--- a/pkgs/misc/sound-of-sorting/default.nix
+++ b/pkgs/misc/sound-of-sorting/default.nix
@@ -4,7 +4,7 @@
 stdenv.mkDerivation rec {
 
   name = "sound-of-sorting-${version}";
-  version = "20150721";
+  version = "unstable-2015-07-21";
 
   src = fetchgit {
     url = "https://github.com/bingmann/sound-of-sorting.git";
