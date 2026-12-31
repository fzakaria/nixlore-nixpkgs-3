From: "Max" <max@privatevoid.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] tack: adopt by manic-systems team
Date: Thu, 31 Dec 2026 15:01:19 +0000
Message-ID: <609856.patch.3dd11118d4a2@nixpkgs.nixlore.dev>
In-Reply-To: <609856@nixpkgs.nixlore.dev>
References: <609856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609856/commits/3dd11118d4a28b899969c394d5a33348acca4d27
X-GitHub-Login: max-privatevoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231150119.nzrnMIqCTQC6W9qDGamZr7GKk-DucBjCI24QCg5LFy8@z>

---
 pkgs/by-name/ta/tack/package.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/by-name/ta/tack/package.nix b/pkgs/by-name/ta/tack/package.nix
index 883944479725..d403d1b87ae2 100644
--- a/pkgs/by-name/ta/tack/package.nix
+++ b/pkgs/by-name/ta/tack/package.nix
@@ -56,12 +56,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "tack";
     license = lib.licenses.eupl12;
     maintainers = with lib.maintainers; [
-      amaanq
-      atagen
-      faukah
-      max
-      NotAShelf
       qweered
     ];
+    teams = [ lib.teams.manic-systems ];
   };
 })
