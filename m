From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] drill: add kamadorueda to maintainers
Date: Thu, 17 Dec 2026 21:49:24 +0000
Message-ID: <603957.patch.cbc022f2a339@nixpkgs.nixlore.dev>
In-Reply-To: <603957@nixpkgs.nixlore.dev>
References: <603957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603957/commits/cbc022f2a339997c2222fb1b7b98ec12d5d342cd
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/dr/drill/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/dr/drill/package.nix b/pkgs/by-name/dr/drill/package.nix
index 5607bf663c7f..a949c7550eb2 100644
--- a/pkgs/by-name/dr/drill/package.nix
+++ b/pkgs/by-name/dr/drill/package.nix
@@ -51,6 +51,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/fcsonline/drill";
     changelog = "https://github.com/fcsonline/drill/releases/tag/${finalAttrs.version}";
     license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ kamadorueda ];
     mainProgram = "drill";
   };
 })
