From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spicedb: 1.57.1 -> 1.57.2
Date: Mon, 14 Dec 2026 19:19:45 +0000
Message-ID: <602434.patch.968ec950b106@nixpkgs.nixlore.dev>
In-Reply-To: <602434@nixpkgs.nixlore.dev>
References: <602434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602434/commits/968ec950b10649df8fe4dd7c90ab21cb7066af94
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spicedb/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spicedb/package.nix b/pkgs/by-name/sp/spicedb/package.nix
index 424b88fabcd2..9b6b653371bd 100644
--- a/pkgs/by-name/sp/spicedb/package.nix
+++ b/pkgs/by-name/sp/spicedb/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "spicedb";
-  version = "1.57.1";
+  version = "1.57.2";
 
   src = fetchFromGitHub {
     owner = "authzed";
     repo = "spicedb";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IU0+eBkEplJ7EDZhw3iaNlRaLb9nJNf7muelLfu46fw=";
+    hash = "sha256-gro752Xa1T8TMO45Oy4ZOSY+tmSr+Atrgbq6ESB2dvE=";
   };
 
-  vendorHash = "sha256-iemsayke/kfrspGAlk0FqwBqEVyP/3RVvp08pFDEi/k=";
+  vendorHash = "sha256-Ok1qWn6yRPNsSbitr4I6AECYAgibGAdcTBxcw1F6MUo=";
 
   ldflags = [
     "-X 'github.com/jzelinskie/cobrautil/v2.Version=${finalAttrs.src.tag}'"
