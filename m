From: "Daniel Fajardo" <danielfajardo@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] bom: add danninx as maintainer
Date: Thu, 24 Dec 2026 03:14:07 +0000
Message-ID: <606760.patch.0c8386815124@nixpkgs.nixlore.dev>
In-Reply-To: <606760@nixpkgs.nixlore.dev>
References: <606760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606760/commits/0c8386815124973350a7a3e01757835019714f6b
X-GitHub-Login: danninx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bom/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bo/bom/package.nix b/pkgs/by-name/bo/bom/package.nix
index 6873ee5f0020..a82b3db28558 100644
--- a/pkgs/by-name/bo/bom/package.nix
+++ b/pkgs/by-name/bo/bom/package.nix
@@ -66,7 +66,7 @@ buildGoModule (finalAttrs: {
     changelog = "https://github.com/kubernetes-sigs/bom/releases/tag/v${finalAttrs.version}";
     description = "Utility to generate SPDX-compliant Bill of Materials manifests";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ developer-guy ];
+    maintainers = with lib.maintainers; [ danninx developer-guy ];
     mainProgram = "bom";
   };
 })
