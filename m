From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] luajitPackages.awesome-wm-widgets: fix version date
Date: Thu, 21 May 2026 14:28:06 +0000
Message-ID: <522675.patch.f78280066e60@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/f78280066e605bea5c94eff1e4c0abc3b4c54035
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/streetturtle/awesome-wm-widgets/commit/2a27e625056c50b40b1519eed623da253d36cc27 was made at 2025-02-16
---
 pkgs/top-level/lua-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
index 873e872640ab..5f7ee8c342cf 100644
--- a/pkgs/top-level/lua-packages.nix
+++ b/pkgs/top-level/lua-packages.nix
@@ -83,7 +83,7 @@ rec {
 
     stdenv.mkDerivation {
       pname = "awesome-wm-widgets";
-      version = "0-unstable-2024-02-15";
+      version = "0-unstable-2025-02-16";
 
       src = fetchFromGitHub {
         owner = "streetturtle";
