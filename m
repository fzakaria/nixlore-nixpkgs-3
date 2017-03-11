From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update default.nix
Date: Sat, 11 Mar 2017 23:03:43 +0000
Message-ID: <23769.patch.17a6c1bc14b2@nixpkgs.nixlore.dev>
In-Reply-To: <23769@nixpkgs.nixlore.dev>
References: <23769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23769/commits/17a6c1bc14b2689c759cc9fa8ffa7c267f65fcab
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/renderdoc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/renderdoc/default.nix b/pkgs/applications/graphics/renderdoc/default.nix
index 9a2646719a02..be4457c932fa 100644
--- a/pkgs/applications/graphics/renderdoc/default.nix
+++ b/pkgs/applications/graphics/renderdoc/default.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
       of any application using Vulkan, D3D11, OpenGL or D3D12 across
       Windows 7 - 10, Linux or Android.
     '';
-    maintainers = maintainers.jansol;
+    maintainers = [maintainers.jansol];
     platforms = platforms.linux;
   };
 }
