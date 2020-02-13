From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inter: 3.11 -> 3.12
Date: Thu, 13 Feb 2020 00:36:57 +0000
Message-ID: <79959.patch.f1bc6ecdeadf@nixpkgs.nixlore.dev>
In-Reply-To: <79959@nixpkgs.nixlore.dev>
References: <79959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79959/commits/f1bc6ecdeadfa620773d40cfbced658fb6e69f1c
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/inter/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/fonts/inter/default.nix b/pkgs/data/fonts/inter/default.nix
index 83779e7618eb..b362600f8003 100644
--- a/pkgs/data/fonts/inter/default.nix
+++ b/pkgs/data/fonts/inter/default.nix
@@ -1,7 +1,7 @@
 { lib, fetchzip }:
 
 let
-  version = "3.11";
+  version = "3.12";
 in fetchzip {
   name = "inter-${version}";
 
@@ -12,7 +12,7 @@ in fetchzip {
     unzip -j $downloadedFile \*.otf -d $out/share/fonts/opentype
   '';
 
-  sha256 = "1bk4q478jy84ylgm1mmh23n8cw1cd3k7gvfih77sd7ya1zv26vl1";
+  sha256 = "0bvzi1an3vdhwmlq6g36w5kd1xxp6cp9pyran8g8rh07xvj8l4l6";
 
   meta = with lib; {
     homepage = https://rsms.me/inter/;
