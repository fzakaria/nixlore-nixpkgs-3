From: "Eva Emmerich" <eva@evaemmerich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] m1n1: add SolidEva to maintainers
Date: Thu, 17 Dec 2026 10:16:26 +0000
Message-ID: <603622.patch.2c1c7ad8ed5c@nixpkgs.nixlore.dev>
In-Reply-To: <603622@nixpkgs.nixlore.dev>
References: <603622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603622/commits/2c1c7ad8ed5c1683899f21657365cbed328849c6
X-GitHub-Login: SolidEva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/m1/m1n1/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/m1/m1n1/package.nix b/pkgs/by-name/m1/m1n1/package.nix
index 0b40d2f06338..a6185baf60e7 100644
--- a/pkgs/by-name/m1/m1n1/package.nix
+++ b/pkgs/by-name/m1/m1n1/package.nix
@@ -153,6 +153,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       flokli
       sempiternal-aurora
+      SolidEva
     ];
     platforms = [ "aarch64-linux" ];
   };
