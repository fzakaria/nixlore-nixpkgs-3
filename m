From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/35] exiflooter: fix meta.mainProgram
Date: Tue, 29 Dec 2026 04:55:59 +0000
Message-ID: <608806.patch.250f14b737d3@nixpkgs.nixlore.dev>
In-Reply-To: <608806@nixpkgs.nixlore.dev>
References: <608806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608806/commits/250f14b737d341dd3f602e34ce461b59dfd48301
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (DeepSeek V4.1 Flash)
---
 pkgs/by-name/ex/exiflooter/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ex/exiflooter/package.nix b/pkgs/by-name/ex/exiflooter/package.nix
index 83f156e0b55b..f64641595bca 100644
--- a/pkgs/by-name/ex/exiflooter/package.nix
+++ b/pkgs/by-name/ex/exiflooter/package.nix
@@ -28,6 +28,6 @@ buildGoModule (finalAttrs: {
     changelog = "https://github.com/aydinnyunus/exifLooter/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ octodi ];
-    mainProgram = "exiflooter";
+    mainProgram = "exifLooter";
   };
 })
