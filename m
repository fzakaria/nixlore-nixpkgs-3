From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] circuit-artist: add iedame to maintainers
Date: Tue, 15 Dec 2026 12:43:37 +0000
Message-ID: <602756.patch.e5a64b828a72@nixpkgs.nixlore.dev>
In-Reply-To: <602756@nixpkgs.nixlore.dev>
References: <602756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602756/commits/e5a64b828a72816f4b454e855c9039d85e4521b2
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ci/circuit-artist/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ci/circuit-artist/package.nix b/pkgs/by-name/ci/circuit-artist/package.nix
index 5d9deb6acc91..25dfe3d50acd 100644
--- a/pkgs/by-name/ci/circuit-artist/package.nix
+++ b/pkgs/by-name/ci/circuit-artist/package.nix
@@ -113,6 +113,9 @@ stdenv.mkDerivation (finalAttrs: {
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
