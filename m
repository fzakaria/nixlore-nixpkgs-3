From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] vulkan-tools: add ilkecan to maintainers
Date: Mon, 21 Dec 2026 12:26:30 +0000
Message-ID: <605492.patch.471b6f41a3e9@nixpkgs.nixlore.dev>
In-Reply-To: <605492@nixpkgs.nixlore.dev>
References: <605492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605492/commits/471b6f41a3e986d72f56f183c6223f0f70ffe1c3
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vu/vulkan-tools/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/vu/vulkan-tools/package.nix b/pkgs/by-name/vu/vulkan-tools/package.nix
index 1fee7feb941d..2fa38a2697ea 100644
--- a/pkgs/by-name/vu/vulkan-tools/package.nix
+++ b/pkgs/by-name/vu/vulkan-tools/package.nix
@@ -129,6 +129,9 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/KhronosGroup/Vulkan-Tools/releases/tag/${finalAttrs.src.tag}";
     platforms = lib.platforms.unix;
     license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.ralith ];
+    maintainers = with lib.maintainers; [
+      ralith
+      ilkecan
+    ];
   };
 })
