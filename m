From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] music-discord-rpc: add kamadorueda to maintainers
Date: Wed, 23 Dec 2026 22:21:02 +0000
Message-ID: <606671.patch.83bd1a754371@nixpkgs.nixlore.dev>
In-Reply-To: <606671@nixpkgs.nixlore.dev>
References: <606671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606671/commits/83bd1a754371a49a0732facf6dbd3a7c51c6a2a8
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223222102.buIyKWARzVqceH6hrnuQvXlrGv9qsaYaKcWAQ5a8Uj8@z>

Assisted-by: Claude Code (claude-sonnet-5-6)
---
 pkgs/by-name/mu/music-discord-rpc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mu/music-discord-rpc/package.nix b/pkgs/by-name/mu/music-discord-rpc/package.nix
index b695baf82ba2..37c8dc0671c0 100644
--- a/pkgs/by-name/mu/music-discord-rpc/package.nix
+++ b/pkgs/by-name/mu/music-discord-rpc/package.nix
@@ -41,7 +41,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/patryk-ku/music-discord-rpc";
     changelog = "https://github.com/patryk-ku/music-discord-rpc/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.kamadorueda ];
     mainProgram = "music-discord-rpc";
   };
 })
