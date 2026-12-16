From: "fazzi" <faaris.ansari@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] mpd-discord-rpc: add fazzi to maintainers
Date: Wed, 16 Dec 2026 13:39:31 +0000
Message-ID: <603204.patch.ccf59d5ce072@nixpkgs.nixlore.dev>
In-Reply-To: <603204@nixpkgs.nixlore.dev>
References: <603204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603204/commits/ccf59d5ce0722cffdb9a69f5b10546b6d78a9333
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4aed5c2a7941b262e2d5cbc3cd1fbfe7715f4db4)
---
 pkgs/by-name/mp/mpd-discord-rpc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mp/mpd-discord-rpc/package.nix b/pkgs/by-name/mp/mpd-discord-rpc/package.nix
index 28cc4cbf32cd..f8319f96755f 100644
--- a/pkgs/by-name/mp/mpd-discord-rpc/package.nix
+++ b/pkgs/by-name/mp/mpd-discord-rpc/package.nix
@@ -32,7 +32,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/JakeStanger/mpd-discord-rpc/";
     changelog = "https://github.com/JakeStanger/mpd-discord-rpc/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ fazzi ];
     mainProgram = "mpd-discord-rpc";
   };
 })
