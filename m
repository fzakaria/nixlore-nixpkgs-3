From: "Daniel Fajardo" <danielfajardo@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] ogen: add danninx as maintainer
Date: Thu, 24 Dec 2026 03:14:09 +0000
Message-ID: <606760.patch.20770ffd5d10@nixpkgs.nixlore.dev>
In-Reply-To: <606760@nixpkgs.nixlore.dev>
References: <606760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606760/commits/20770ffd5d1000b90cb77f804302d253dbc4e8a5
X-GitHub-Login: danninx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/og/ogen/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/og/ogen/package.nix b/pkgs/by-name/og/ogen/package.nix
index 2c066f520265..d0cd5d85bf36 100644
--- a/pkgs/by-name/og/ogen/package.nix
+++ b/pkgs/by-name/og/ogen/package.nix
@@ -29,7 +29,7 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/ogen-go/ogen";
     changelog = "https://github.com/ogen-go/ogen/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ seanrmurphy ];
+    maintainers = with lib.maintainers; [ danninx seanrmurphy ];
     mainProgram = "ogen";
   };
 })
