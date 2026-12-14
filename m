From: "Dustin Frisch" <fooker@lab.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] softflowd: fix typo in release URL
Date: Mon, 14 Dec 2026 19:45:02 +0000
Message-ID: <602445.patch.d4fb4209a7bd@nixpkgs.nixlore.dev>
In-Reply-To: <602445@nixpkgs.nixlore.dev>
References: <602445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602445/commits/d4fb4209a7bdafab0c0a911b8dc5b59f2c66c4e8
X-GitHub-Login: fooker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/softflowd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/so/softflowd/package.nix b/pkgs/by-name/so/softflowd/package.nix
index 658717151141..346ea7a5ff4b 100644
--- a/pkgs/by-name/so/softflowd/package.nix
+++ b/pkgs/by-name/so/softflowd/package.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Flow-based network traffic analyser capable of Cisco NetFlow";
     homepage = "https://github.com/irino/softflowd";
-    changelog = "https://github.com/irino/softflowd/releases/tag/spftflowd-v${finalAttrs.version}";
+    changelog = "https://github.com/irino/softflowd/releases/tag/softflowd-v${finalAttrs.version}";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ fooker ];
     platforms = lib.platforms.unix;
