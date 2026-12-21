From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/18] qui: add connor-grady as maintainer
Date: Mon, 21 Dec 2026 23:17:34 +0000
Message-ID: <605759.patch.43f62b6cd1e4@nixpkgs.nixlore.dev>
In-Reply-To: <605759@nixpkgs.nixlore.dev>
References: <605759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605759/commits/43f62b6cd1e4d6da193cdd5061639d45df422c90
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221231734.oSeQ17eIVVQn2bQrAuCahDDveZ0TU7bSoDUVWbjShNw@z>

Assisted-by: OpenCode (Claude Opus 5.5)
---
 pkgs/by-name/qu/qui/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/qu/qui/package.nix b/pkgs/by-name/qu/qui/package.nix
index 98727a271f0b..e10c759a0426 100644
--- a/pkgs/by-name/qu/qui/package.nix
+++ b/pkgs/by-name/qu/qui/package.nix
@@ -115,6 +115,7 @@ buildGo127Module (finalAttrs: {
     maintainers = with lib.maintainers; [
       pta2002
       AAAAAASomeThingsFailToEvaluate
+      connor-grady
     ];
     mainProgram = "qui";
     platforms = lib.platforms.unix;
