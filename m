From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] amiberry: add iedame to maintainers
Date: Wed, 30 Dec 2026 12:45:15 +0000
Message-ID: <609413.patch.172b4aa2e244@nixpkgs.nixlore.dev>
In-Reply-To: <609413@nixpkgs.nixlore.dev>
References: <609413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609413/commits/172b4aa2e244832d0aa623635f1745f44a32c3f2
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/am/amiberry/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/am/amiberry/package.nix b/pkgs/by-name/am/amiberry/package.nix
index afc55f44875c..1607c5a88859 100644
--- a/pkgs/by-name/am/amiberry/package.nix
+++ b/pkgs/by-name/am/amiberry/package.nix
@@ -70,7 +70,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Optimized Amiga emulator for Linux/macOS";
     license = lib.licenses.gpl3;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ samirbgno ];
+    maintainers = with lib.maintainers; [
+      samirbgno
+      iedame
+    ];
     mainProgram = "amiberry";
   };
 })
