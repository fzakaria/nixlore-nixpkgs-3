From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ipatool: add kamadorueda to maintainers
Date: Tue, 22 Dec 2026 16:39:32 +0000
Message-ID: <606023.patch.576293f17513@nixpkgs.nixlore.dev>
In-Reply-To: <606023@nixpkgs.nixlore.dev>
References: <606023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606023/commits/576293f175131a2f3b978e6939b9b015d2ba6e87
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/ip/ipatool/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ip/ipatool/package.nix b/pkgs/by-name/ip/ipatool/package.nix
index 9197428dfe51..a993ec5d76cd 100644
--- a/pkgs/by-name/ip/ipatool/package.nix
+++ b/pkgs/by-name/ip/ipatool/package.nix
@@ -65,7 +65,7 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/majd/ipatool";
     changelog = "https://github.com/majd/ipatool/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ kamadorueda ];
     mainProgram = "ipatool";
   };
 })
