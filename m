From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gomplate: 5.3.2 -> 5.3.3
Date: Thu, 31 Dec 2026 09:05:55 +0000
Message-ID: <609747.patch.ffc803ce1627@nixpkgs.nixlore.dev>
In-Reply-To: <609747@nixpkgs.nixlore.dev>
References: <609747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609747/commits/ffc803ce1627688fede5ee0f5880ce3842c84fd2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gomplate/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gomplate/package.nix b/pkgs/by-name/go/gomplate/package.nix
index 8ce164924613..bfec78ffe154 100644
--- a/pkgs/by-name/go/gomplate/package.nix
+++ b/pkgs/by-name/go/gomplate/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gomplate";
-  version = "5.3.2";
+  version = "5.3.3";
 
   src = fetchFromGitHub {
     owner = "hairyhenderson";
     repo = "gomplate";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cCa+i56lveGiNRS/O+0T/8TR1k5BRM2j4qlGlwktTbU=";
+    hash = "sha256-MHh4yCp+b88xKn2rtA5kpFz6Zv6hAR4rxm85I4fdjls=";
   };
 
-  vendorHash = "sha256-XPuHKPvV7w/r/aIvXplTTFx7P0qHgoM4PtqGVhMR4lw=";
+  vendorHash = "sha256-NwluxTPoROUTaV3+E0mAX3+Fc/YdUAuBzv0Oow4fC+g=";
 
   ldflags = [
     "-s"
