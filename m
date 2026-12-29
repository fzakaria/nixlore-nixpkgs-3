From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/35] nvmetcfg: fix meta.mainProgram
Date: Tue, 29 Dec 2026 04:56:04 +0000
Message-ID: <608806.patch.a73ff13e4169@nixpkgs.nixlore.dev>
In-Reply-To: <608806@nixpkgs.nixlore.dev>
References: <608806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608806/commits/a73ff13e41694e517052209891ce8e2a33208386
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (DeepSeek V4.1 Flash)
---
 pkgs/by-name/nv/nvmetcfg/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/nv/nvmetcfg/package.nix b/pkgs/by-name/nv/nvmetcfg/package.nix
index 14027a24e4af..905ef78fa005 100644
--- a/pkgs/by-name/nv/nvmetcfg/package.nix
+++ b/pkgs/by-name/nv/nvmetcfg/package.nix
@@ -27,7 +27,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/vifino/nvmetcfg";
     license = lib.licenses.isc;
     maintainers = with lib.maintainers; [ nickcao ];
-    mainProgram = "nvmetcfg";
+    mainProgram = "nvmet";
     platforms = lib.platforms.linux;
   };
 })
