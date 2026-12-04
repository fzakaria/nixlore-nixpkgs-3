From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cockpit: 372 -> 374
Date: Fri, 04 Dec 2026 00:10:17 +0000
Message-ID: <597269.patch.0fa17770e7c7@nixpkgs.nixlore.dev>
In-Reply-To: <597269@nixpkgs.nixlore.dev>
References: <597269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597269/commits/0fa17770e7c76d6bd95f16d512ff4a8941888b53
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cockpit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/cockpit/package.nix b/pkgs/by-name/co/cockpit/package.nix
index 2682c6eea06d..48153531491d 100644
--- a/pkgs/by-name/co/cockpit/package.nix
+++ b/pkgs/by-name/co/cockpit/package.nix
@@ -47,13 +47,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "cockpit";
-  version = "372";
+  version = "374";
 
   src = fetchFromGitHub {
     owner = "cockpit-project";
     repo = "cockpit";
     tag = finalAttrs.version;
-    hash = "sha256-ZK1bT61kkHT0FScbqsXMU7PJmYPOYMxtaAREyJCIgSA=";
+    hash = "sha256-zXYuFEVoz0WlnMLJqKhX/EvbP9rNSH4TT0x8u5xWRuE=";
     fetchSubmodules = true;
   };
 
