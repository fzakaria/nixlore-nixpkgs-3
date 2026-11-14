From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hebcal: 5.17.0 -> 5.20.0
Date: Sat, 14 Nov 2026 03:48:18 +0000
Message-ID: <587950.patch.1660e21c2935@nixpkgs.nixlore.dev>
In-Reply-To: <587950@nixpkgs.nixlore.dev>
References: <587950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587950/commits/1660e21c29354989be27aaac29b2a5a3da081c3c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hebcal/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/he/hebcal/package.nix b/pkgs/by-name/he/hebcal/package.nix
index 7f26f4318f39..000b92c66ef0 100644
--- a/pkgs/by-name/he/hebcal/package.nix
+++ b/pkgs/by-name/he/hebcal/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "hebcal";
-  version = "5.17.0";
+  version = "5.20.0";
 
   src = fetchFromGitHub {
     owner = "hebcal";
     repo = "hebcal";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IZUuIFEtJuUQNR2dWlfv0K3ffQw/eFx5kMmxLrinTlA=";
+    hash = "sha256-Fy9Qf4I4i1t0GBz036R1v2ciVnoJK3NPaRet2iLV1j8=";
   };
 
   vendorHash = null;
