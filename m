From: "jpathy" <15735913+jpathy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fix hash
Date: Sun, 05 Aug 2018 12:40:51 +0000
Message-ID: <44502.patch.b94c1377a5b9@nixpkgs.nixlore.dev>
In-Reply-To: <44502@nixpkgs.nixlore.dev>
References: <44502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44502/commits/b94c1377a5b9f2b8a8528eedb85b3017eb76df17
X-GitHub-Login: jpathy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/palemoon/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/palemoon/default.nix b/pkgs/applications/networking/browsers/palemoon/default.nix
index cfb2f6959746..f19704660ccc 100644
--- a/pkgs/applications/networking/browsers/palemoon/default.nix
+++ b/pkgs/applications/networking/browsers/palemoon/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
     owner  = "MoonchildProductions";
     repo   = "Pale-Moon";
     rev    = version + "_Release";
-    sha256 = "0xfkbxa8618zb379m3aaycmbz0lj1s5f2mlwgykp8d5qyvd35bdj";
+    sha256 = "0ir5gzhw98gfn15x58g1fwi11jd7gysvacqxg1v0jdjhgdl4m5sx";
   };
 
   desktopItem = makeDesktopItem {
