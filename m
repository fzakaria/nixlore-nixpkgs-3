From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] telegraf: 1.40.4 -> 1.41.0
Date: Tue, 15 Dec 2026 12:30:16 +0000
Message-ID: <602748.patch.f3932ec5f768@nixpkgs.nixlore.dev>
In-Reply-To: <602748@nixpkgs.nixlore.dev>
References: <602748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602748/commits/f3932ec5f768d9657411193a29d0b3d8fa2ba39e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/telegraf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/telegraf/package.nix b/pkgs/by-name/te/telegraf/package.nix
index 5261008b1f47..cea8ed718707 100644
--- a/pkgs/by-name/te/telegraf/package.nix
+++ b/pkgs/by-name/te/telegraf/package.nix
@@ -10,7 +10,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "telegraf";
-  version = "1.40.4";
+  version = "1.41.0";
 
   subPackages = [ "cmd/telegraf" ];
 
@@ -18,10 +18,10 @@ buildGoModule (finalAttrs: {
     owner = "influxdata";
     repo = "telegraf";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-/PjEL1rxGFJgE3Jh2D4vj1KFGdJJb0gnmFiFSrLIx5E=";
+    hash = "sha256-NmzQiOyn2I4mL8jjF6cIvVzb698LdCstNqaw6Bi/zDc=";
   };
 
-  vendorHash = "sha256-oKnDXoTBrVl3qrdhl94MfW/Xj0JN5VXC15eCOOd3pO0=";
+  vendorHash = "sha256-c8XfNY8y7uxnKVlzSnFCVa+AhNy0wTYRRU/eQ+i4Fl0=";
   proxyVendor = true;
 
   ldflags = [
