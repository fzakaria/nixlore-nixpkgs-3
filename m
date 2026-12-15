From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] xlife: add iedame to maintainers
Date: Tue, 15 Dec 2026 02:52:42 +0000
Message-ID: <602615.patch.29efcef1465b@nixpkgs.nixlore.dev>
In-Reply-To: <602615@nixpkgs.nixlore.dev>
References: <602615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602615/commits/29efcef1465bd1755857d7fba11fa4aea4ea80d0
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/xl/xlife/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xl/xlife/package.nix b/pkgs/by-name/xl/xlife/package.nix
index aef36c276bfc..71739db4b798 100644
--- a/pkgs/by-name/xl/xlife/package.nix
+++ b/pkgs/by-name/xl/xlife/package.nix
@@ -75,7 +75,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "http://litwr2.atspace.eu/xlife.php";
     description = "Conway's Game of Life and other cellular automata, for X";
     license = lib.licenses.hpndSellVariant;
-    maintainers = with lib.maintainers; [ djanatyn ];
+    maintainers = with lib.maintainers; [
+      djanatyn
+      iedame
+    ];
     mainProgram = "xlife";
     broken = stdenv.hostPlatform.isDarwin;
   };
