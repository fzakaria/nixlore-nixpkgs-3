From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] circuit-artist: add iedame to maintainers
Date: Tue, 15 Dec 2026 12:43:37 +0000
Message-ID: <602756.patch.7a1c5f402e4b@nixpkgs.nixlore.dev>
In-Reply-To: <602756@nixpkgs.nixlore.dev>
References: <602756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602756/commits/7a1c5f402e4b0cf587de2553fc82b7a9d6b7ddfe
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215124337.KhfEaSdJzbSneq4Hw3jN0coQAuaVQ7EdrNbnMEMv8no@z>

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ci/circuit-artist/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ci/circuit-artist/package.nix b/pkgs/by-name/ci/circuit-artist/package.nix
index 81b18db2f4bf..c1652b1eb0c1 100644
--- a/pkgs/by-name/ci/circuit-artist/package.nix
+++ b/pkgs/by-name/ci/circuit-artist/package.nix
@@ -107,6 +107,9 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/lets-all-be-stupid-forever/circuit-artist";
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    maintainers = with lib.maintainers; [ _0xAdk ];
+    maintainers = with lib.maintainers; [
+      _0xAdk
+      iedame
+    ];
   };
 })
