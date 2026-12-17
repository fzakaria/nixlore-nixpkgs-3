From: "Cassie" <37855219+CodeF53@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] godsvg: remove CodeF53 from maintainers
Date: Thu, 17 Dec 2026 14:41:31 +0000
Message-ID: <603798.patch.0aef8099c063@nixpkgs.nixlore.dev>
In-Reply-To: <603798@nixpkgs.nixlore.dev>
References: <603798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603798/commits/0aef8099c063e227268d7a9aa2f0b5658c009138
X-GitHub-Login: CodeF53
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/godsvg/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/go/godsvg/package.nix b/pkgs/by-name/go/godsvg/package.nix
index 5d26ebbe20cb..ec53ff6bef45 100644
--- a/pkgs/by-name/go/godsvg/package.nix
+++ b/pkgs/by-name/go/godsvg/package.nix
@@ -82,7 +82,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "godsvg";
     maintainers = with lib.maintainers; [
       mochienya
-      CodeF53
     ];
   };
 })
