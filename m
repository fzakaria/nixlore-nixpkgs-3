From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] famistudio: Replace OPNA2608 maintenance with Gaming team maintenance
Date: Fri, 25 Dec 2026 00:41:57 +0000
Message-ID: <607092.patch.ccc77428c192@nixpkgs.nixlore.dev>
In-Reply-To: <607092@nixpkgs.nixlore.dev>
References: <607092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607092/commits/ccc77428c192de6ea6861e2cbd58b4439c2cab3d
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/famistudio/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/famistudio/package.nix b/pkgs/by-name/fa/famistudio/package.nix
index faacdf081d7e..81d8a25eb178 100644
--- a/pkgs/by-name/fa/famistudio/package.nix
+++ b/pkgs/by-name/fa/famistudio/package.nix
@@ -184,9 +184,7 @@ buildDotnetModule (finalAttrs: {
       or Famicom. It is targeted at both chiptune artists and NES homebrewers.
     '';
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      OPNA2608
-    ];
+    teams = [ lib.teams.gaming ];
     platforms = lib.platforms.unix;
     mainProgram = "FamiStudio";
   };
