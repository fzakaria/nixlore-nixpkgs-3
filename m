From: "nicknb" <nicknb@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] reader: fix license
Date: Wed, 16 Dec 2026 15:52:25 +0000
Message-ID: <603245.patch.62bf8cdb2c26@nixpkgs.nixlore.dev>
In-Reply-To: <603245@nixpkgs.nixlore.dev>
References: <603245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603245/commits/62bf8cdb2c26fff2d3da741997dfef18e923dbe5
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

License was changed from GPL3 to SEGV in a49cc5p4 [0].

[0]: https://github.com/mrusme/reader/commit/a49cc5449e9ce649d586d2d4dbe7d74dd782abad
---
 pkgs/by-name/re/reader/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/reader/package.nix b/pkgs/by-name/re/reader/package.nix
index 2a8d2eec4adf..dc6e91118871 100644
--- a/pkgs/by-name/re/reader/package.nix
+++ b/pkgs/by-name/re/reader/package.nix
@@ -34,7 +34,7 @@ buildGoModule (finalAttrs: {
     description = "Lightweight tool offering better readability of web pages on the CLI";
     homepage = "https://github.com/mrusme/reader";
     changelog = "https://github.com/mrusme/reader/releases";
-    license = lib.licenses.gpl3Plus;
+    license = lib.licenses.segv;
     maintainers = with lib.maintainers; [ theobori ];
     mainProgram = "reader";
   };
