From: "jpathy" <15735913+jpathy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Palemoon update to 27.9.4
Date: Sun, 05 Aug 2018 12:40:50 +0000
Message-ID: <44502.patch.9f0e22af441d@nixpkgs.nixlore.dev>
In-Reply-To: <44502@nixpkgs.nixlore.dev>
References: <44502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44502/commits/9f0e22af441d48527fc2429c68aef3d23bb8628b
X-GitHub-Login: jpathy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/palemoon/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/palemoon/default.nix b/pkgs/applications/networking/browsers/palemoon/default.nix
index e6b5ee641ee4..cfb2f6959746 100644
--- a/pkgs/applications/networking/browsers/palemoon/default.nix
+++ b/pkgs/applications/networking/browsers/palemoon/default.nix
@@ -10,14 +10,14 @@
 
 stdenv.mkDerivation rec {
   name = "palemoon-${version}";
-  version = "27.9.2";
+  version = "27.9.4";
 
   src = fetchFromGitHub {
     name   = "palemoon-src";
     owner  = "MoonchildProductions";
     repo   = "Pale-Moon";
     rev    = version + "_Release";
-    sha256 = "0v6vgkxac2s1hw1namvrjysj2k1kbkabwdxrpq6kyd8svr7n974r";
+    sha256 = "0xfkbxa8618zb379m3aaycmbz0lj1s5f2mlwgykp8d5qyvd35bdj";
   };
 
   desktopItem = makeDesktopItem {
