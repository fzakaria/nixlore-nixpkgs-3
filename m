From: "sorki" <srk@48.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] coreboot-toolchain: add myself as maintainer
Date: Fri, 01 Jan 2027 15:04:01 +0000
Message-ID: <610183.patch.ba71b4708ae3@nixpkgs.nixlore.dev>
In-Reply-To: <610183@nixpkgs.nixlore.dev>
References: <610183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610183/commits/ba71b4708ae33ad996e2bba1a5f57acbd4345380
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/coreboot-toolchain/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/misc/coreboot-toolchain/default.nix b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
index 3664f633d63f..d62d2a4c9393 100644
--- a/pkgs/development/tools/misc/coreboot-toolchain/default.nix
+++ b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
@@ -76,6 +76,7 @@ let
           maintainers = with lib.maintainers; [
             felixsinger
             jmbaur
+            sorki
           ];
           platforms = lib.platforms.linux;
         };
