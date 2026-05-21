From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] shadowsocks-v2ray-plugin: fix version date
Date: Thu, 21 May 2026 14:28:12 +0000
Message-ID: <522675.patch.e7b0a1786cab@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/e7b0a1786cabf8ad14b4ad9f5f57790dbf5d37bb
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/shadowsocks/v2ray-plugin/commit/e9af1cdd2549d528deb20a4ab8d61c5fbe51f306 was made at 2024-11-02
---
 pkgs/by-name/sh/shadowsocks-v2ray-plugin/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sh/shadowsocks-v2ray-plugin/package.nix b/pkgs/by-name/sh/shadowsocks-v2ray-plugin/package.nix
index 616f1208bf54..2a880d41189a 100644
--- a/pkgs/by-name/sh/shadowsocks-v2ray-plugin/package.nix
+++ b/pkgs/by-name/sh/shadowsocks-v2ray-plugin/package.nix
@@ -6,7 +6,7 @@
 
 buildGoModule {
   pname = "shadowsocks-v2ray-plugin";
-  version = "1.3.2-unstable-2025-09-05";
+  version = "1.3.2-unstable-2024-11-02";
 
   src = fetchFromGitHub {
     owner = "shadowsocks";
