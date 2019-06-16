From: =?utf-8?q?Nils_ANDR=C3=89-CHANG?= <nils.andre.chang@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alacritty: build on i686-linux
Date: Sun, 16 Jun 2019 10:57:08 +0000
Message-ID: <63199.patch.d1f66db4de29@nixpkgs.nixlore.dev>
In-Reply-To: <63199@nixpkgs.nixlore.dev>
References: <63199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63199/commits/d1f66db4de299bac1e69f4af5948945614366aca
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/alacritty/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/alacritty/default.nix b/pkgs/applications/misc/alacritty/default.nix
index dfd1ddf8503f..b8728801f4c5 100644
--- a/pkgs/applications/misc/alacritty/default.nix
+++ b/pkgs/applications/misc/alacritty/default.nix
@@ -119,6 +119,6 @@ in buildRustPackage rec {
     homepage = https://github.com/jwilm/alacritty;
     license = with licenses; [ asl20 ];
     maintainers = with maintainers; [ mic92 ];
-    platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-linux" ];
+    platforms = [ "x86_64-linux" "i686-linux" "x86_64-darwin" "aarch64-linux" ];
   };
 }
