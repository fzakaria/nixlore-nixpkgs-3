From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/37] obs-studio-plugins.obs-advanced-masks: remove mainProgram
Date: Fri, 25 Dec 2026 15:54:36 +0000
Message-ID: <607269.patch.0ef20c66ea49@nixpkgs.nixlore.dev>
In-Reply-To: <607269@nixpkgs.nixlore.dev>
References: <607269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607269/commits/0ef20c66ea49bb43ad72688bd63bfe7c0dc169ee
X-GitHub-Login: curoky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 .../obs-studio-plugin-set/plugins/obs-advanced-masks/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-advanced-masks/package.nix b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-advanced-masks/package.nix
index 7c09b96e4e1e..538f68c34766 100644
--- a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-advanced-masks/package.nix
+++ b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-advanced-masks/package.nix
@@ -57,7 +57,6 @@ stdenv.mkDerivation (finalAttrs: {
       rytswd
       mistyttm
     ];
-    mainProgram = "obs-advanced-masks";
     inherit (obs-studio.meta) platforms;
   };
 })
