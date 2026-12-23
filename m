From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drone-scp: 1.8.3 -> 1.8.4
Date: Wed, 23 Dec 2026 15:35:41 +0000
Message-ID: <606518.patch.45f865eb9b2f@nixpkgs.nixlore.dev>
In-Reply-To: <606518@nixpkgs.nixlore.dev>
References: <606518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606518/commits/45f865eb9b2fc208fe685b742017fc45814a1f8e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drone-scp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dr/drone-scp/package.nix b/pkgs/by-name/dr/drone-scp/package.nix
index f0348eb46725..d89dd152b814 100644
--- a/pkgs/by-name/dr/drone-scp/package.nix
+++ b/pkgs/by-name/dr/drone-scp/package.nix
@@ -5,13 +5,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "drone-scp";
-  version = "1.8.3";
+  version = "1.8.4";
 
   src = fetchFromGitHub {
     owner = "appleboy";
     repo = "drone-scp";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-DaNHdNkjiGWz/T0zAFrhNkB1PHG64Gt85uJtWmX2lII=";
+    hash = "sha256-TdYWRTAPDoxSJglK64o+39ePiZauqQ58uBjTe30Gf0s=";
   };
 
   vendorHash = "sha256-x0saXXcnCFaABYpwJRSo1+l2R4EaWSowCdHd+TA71kc=";
