From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] goxel: meta.platforms correction
Date: Fri, 19 Apr 2019 10:43:36 +0000
Message-ID: <59882.patch.a1a83d3dc595@nixpkgs.nixlore.dev>
In-Reply-To: <59882@nixpkgs.nixlore.dev>
References: <59882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59882/commits/a1a83d3dc5952bc33ae6796993f934a1b6b7cb7b
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/goxel/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/goxel/default.nix b/pkgs/applications/graphics/goxel/default.nix
index b97a292a7683..488c3eacc019 100644
--- a/pkgs/applications/graphics/goxel/default.nix
+++ b/pkgs/applications/graphics/goxel/default.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
     description = "Open Source 3D voxel editor";
     homepage = https://guillaumechereau.github.io/goxel/;
     license = licenses.gpl3;
-    platforms = [ platforms.linux ];
+    platforms = platforms.linux;
     maintainers = with maintainers; [ tilpner ];
   };
 }
