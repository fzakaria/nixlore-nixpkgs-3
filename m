From: "Cassie" <37855219+CodeF53@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] readium: remove CodeF53 from maintainers
Date: Thu, 17 Dec 2026 16:54:00 +0000
Message-ID: <603838.patch.bc926c26ae43@nixpkgs.nixlore.dev>
In-Reply-To: <603838@nixpkgs.nixlore.dev>
References: <603838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603838/commits/bc926c26ae437b8021340f6c68e33f0a2808a5ef
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d61a2a74b9234df63504a8449b4d468eb261b75b)
---
 pkgs/by-name/re/readium/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/readium/package.nix b/pkgs/by-name/re/readium/package.nix
index 8f4a9a422798..0944a45e7e8d 100644
--- a/pkgs/by-name/re/readium/package.nix
+++ b/pkgs/by-name/re/readium/package.nix
@@ -34,6 +34,6 @@ buildGoModule (finalAttrs: {
     changelog = "https://github.com/readium/cli/blob/develop/CHANGELOG.MD";
     license = lib.licenses.bsd3;
     mainProgram = "readium";
-    maintainers = with lib.maintainers; [ CodeF53 ];
+    maintainers = [ ];
   };
 })
