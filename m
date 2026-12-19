From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wl-screenrec: 0.3.2 -> 0.3.3
Date: Sat, 19 Dec 2026 23:54:00 +0000
Message-ID: <604856.patch.bd465775f810@nixpkgs.nixlore.dev>
In-Reply-To: <604856@nixpkgs.nixlore.dev>
References: <604856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604856/commits/bd465775f8104dda38c5bd863bc44e162c6ce407
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wl-screenrec/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wl/wl-screenrec/package.nix b/pkgs/by-name/wl/wl-screenrec/package.nix
index 607b74435b40..4b7fa48fee3b 100644
--- a/pkgs/by-name/wl/wl-screenrec/package.nix
+++ b/pkgs/by-name/wl/wl-screenrec/package.nix
@@ -13,16 +13,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wl-screenrec";
-  version = "0.3.2";
+  version = "0.3.3";
 
   src = fetchFromGitHub {
     owner = "rosalyntg";
     repo = "wl-screenrec";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-x311y/0wRBXvpmVNRh6/TbLgHYvl1y589PNRjW2NCJc=";
+    hash = "sha256-6XXd0X70Thq0W6vBou6I4Ohmz7V+J8XycyfmtJBBoZw=";
   };
 
-  cargoHash = "sha256-3/yVWVNLu03PhgJTwyeatSVY3cvGtWhwEwpvPdBGnKs=";
+  cargoHash = "sha256-FYpusXJYB/xrJNu+F1k+eph0KE6eNrBs+9G/yErk+e8=";
 
   nativeBuildInputs = [
     pkg-config
