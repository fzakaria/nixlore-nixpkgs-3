From: "Esteve Fernandez" <33620+esteve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] Update pkgs/by-name/ta/tangled-knot/package.nix
Date: Mon, 21 Dec 2026 22:08:50 +0000
Message-ID: <605737.patch.014cf9f39ca2@nixpkgs.nixlore.dev>
In-Reply-To: <605737@nixpkgs.nixlore.dev>
References: <605737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605737/commits/014cf9f39ca2d17918f3b5eb779bc0af32162438
X-GitHub-Login: esteve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Niklas Korz <niklas@niklaskorz.de>
---
 pkgs/by-name/ta/tangled-knot/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/tangled-knot/package.nix b/pkgs/by-name/ta/tangled-knot/package.nix
index 76d485ec374e..319f31bb8490 100644
--- a/pkgs/by-name/ta/tangled-knot/package.nix
+++ b/pkgs/by-name/ta/tangled-knot/package.nix
@@ -91,7 +91,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     updateScript = nix-update-script {
       extraArgs = [
         "--version-regex"
-        "v(\\d+\\.\\d+\\.\\d+)$"
+        "^knot-v(\\d+\\.\\d+\\.\\d+)$"
       ];
     };
   };
