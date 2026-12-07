From: "Harshith reddy" <me.harshithreddy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/by-name/za/zasper/package.nix
Date: Mon, 07 Dec 2026 09:45:31 +0000
Message-ID: <598685.patch.06770bac7084@nixpkgs.nixlore.dev>
In-Reply-To: <598685@nixpkgs.nixlore.dev>
References: <598685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598685/commits/06770bac7084de21de07fce7df6105186cec80d9
X-GitHub-Login: NotHr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Guelakais <koroyeldiores@gmail.com>
---
 pkgs/by-name/za/zasper/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/za/zasper/package.nix b/pkgs/by-name/za/zasper/package.nix
index 1788d2e0a8b3..72ab187c46d4 100644
--- a/pkgs/by-name/za/zasper/package.nix
+++ b/pkgs/by-name/za/zasper/package.nix
@@ -49,8 +49,6 @@ buildGoModule (finalAttrs: {
     cp -r ${finalAttrs.ui} ui/build
     chmod -R u+w ui/build
   '';
-
-  # Test helper binary, should not be installed.
   excludedPackages = [ "internal/agents/agenttest/fakeagent" ];
 
   ldflags = [
