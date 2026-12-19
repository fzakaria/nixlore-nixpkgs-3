From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] dux-calendar: 2.1.2 -> 2.2.0
Date: Sat, 19 Dec 2026 09:40:01 +0000
Message-ID: <604580.patch.5bacb5c46bc3@nixpkgs.nixlore.dev>
In-Reply-To: <604580@nixpkgs.nixlore.dev>
References: <604580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604580/commits/5bacb5c46bc380c19ffff0338a8055f2b6214432
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dux-calendar/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/du/dux-calendar/package.nix b/pkgs/by-name/du/dux-calendar/package.nix
index 489025e89426..327e725ee1ff 100644
--- a/pkgs/by-name/du/dux-calendar/package.nix
+++ b/pkgs/by-name/du/dux-calendar/package.nix
@@ -9,7 +9,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "dux-calendar";
-  version = "2.1.2";
+  version = "2.2.0";
 
   __structuredAttrs = true;
 
@@ -18,12 +18,12 @@ buildGo127Module (finalAttrs: {
     repo = "dux-calendar";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-8S/mHD5H7n/8ByHEjnOkMXIGoV77QdKM2TuLQZK5lIs=";
+    hash = "sha256-prIE67nZ37QQ+eYqHZDR3IVB3yqjKSbGnVilMsLhYVU=";
   };
 
   modRoot = "core";
 
-  vendorHash = "sha256-JT6mHK52mIJh4lzVWYVpqNY2S2oeinSWBIKaI3TiY34=";
+  vendorHash = "sha256-N15SmKrJABfSvU4kfw9bhw7Jh9eQ9KafdHWxQ71wG6s=";
 
   subPackages = [ "cmd/dcal" ];
 
