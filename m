From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rhash: 1.4.6 -> 1.4.7
Date: Mon, 14 Dec 2026 22:43:07 +0000
Message-ID: <602530.patch.847ad949f160@nixpkgs.nixlore.dev>
In-Reply-To: <602530@nixpkgs.nixlore.dev>
References: <602530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602530/commits/847ad949f16002f9ba021b7fde3aeaf92f882010
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rh/rhash/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rh/rhash/package.nix b/pkgs/by-name/rh/rhash/package.nix
index 0f37c334af04..4b39a40113a3 100644
--- a/pkgs/by-name/rh/rhash/package.nix
+++ b/pkgs/by-name/rh/rhash/package.nix
@@ -8,14 +8,14 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "1.4.6";
+  version = "1.4.7";
   pname = "rhash";
 
   src = fetchFromGitHub {
     owner = "rhash";
     repo = "RHash";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9/kFI38PG3AKsdDqEV/wEzSel9IlQQ/pvOyhU/N/aV0=";
+    hash = "sha256-zTU5cPl6VCRP2cb9ZPQLb/Nm6UwKEuwTsZSIbKHm5yY=";
   };
 
   nativeBuildInputs = [ which ];
