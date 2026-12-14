From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] zoom: add iedame to maintainers
Date: Mon, 14 Dec 2026 16:55:21 +0000
Message-ID: <602395.patch.f780dff7d0ad@nixpkgs.nixlore.dev>
In-Reply-To: <602395@nixpkgs.nixlore.dev>
References: <602395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602395/commits/f780dff7d0adb717267e1b7faee44cf8cc0a21f2
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/zo/zoom/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/zo/zoom/package.nix b/pkgs/by-name/zo/zoom/package.nix
index e1684c930d7d..221e23e98bd0 100644
--- a/pkgs/by-name/zo/zoom/package.nix
+++ b/pkgs/by-name/zo/zoom/package.nix
@@ -106,5 +106,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3;
     platforms = lib.platforms.linux;
     mainProgram = "zoom";
+    maintainers = with lib.maintainers; [ iedame ];
   };
 })
