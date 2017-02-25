From: "Ji-Haeng Huh" <jhhuh.note@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] yasr: source url in terms of name and version
Date: Sat, 25 Feb 2017 21:34:13 +0000
Message-ID: <23188.patch.851422c9779d@nixpkgs.nixlore.dev>
In-Reply-To: <23188@nixpkgs.nixlore.dev>
References: <23188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23188/commits/851422c9779d583b0b7357c07c3eeff3ad5ca9f5
X-GitHub-Login: jhhuh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/yasr/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/yasr/default.nix b/pkgs/applications/audio/yasr/default.nix
index b7399ce5d960..b700cc0bd83d 100644
--- a/pkgs/applications/audio/yasr/default.nix
+++ b/pkgs/applications/audio/yasr/default.nix
@@ -6,7 +6,7 @@ stdenv.mkDerivation rec {
   version = "0.6.9";
   
   src = fetchurl {
-    url = "https://sourceforge.net/projects/yasr/files/yasr/0.6.9/yasr-0.6.9.tar.gz";
+    url = "https://sourceforge.net/projects/yasr/files/yasr/${version}/${name}.tar.gz";
     sha256 = "1prv9r9y6jb5ga5578ldiw507fa414m60xhlvjl29278p3x7rwa1";
   };
   
