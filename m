From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] np2kai: add iedame to maintainers
Date: Sat, 19 Dec 2026 22:50:27 +0000
Message-ID: <604835.patch.c11b0285bd5e@nixpkgs.nixlore.dev>
In-Reply-To: <604835@nixpkgs.nixlore.dev>
References: <604835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604835/commits/c11b0285bd5e58f2c1eabcbffc5c77b08418ab6d
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit a3ef3b481144f1c1cac72b330b74c4301e6ddc14)
---
 pkgs/by-name/np/np2kai/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/np/np2kai/package.nix b/pkgs/by-name/np/np2kai/package.nix
index ab157305fa41..558958303312 100644
--- a/pkgs/by-name/np/np2kai/package.nix
+++ b/pkgs/by-name/np/np2kai/package.nix
@@ -126,7 +126,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Information on the repo is untrustworthy.
     # This is a fork from the original np2, which lacked any licensing information for most of its code -> Unfree
     license = lib.licenses.unfree;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ iedame ];
     mainProgram = "${if enableX11 then "x" else "sdl"}np21kai_sdl2";
     platforms = lib.platforms.x86;
   };
