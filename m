From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pnpm_10: 10.34.7 -> 10.34.10
Date: Sun, 01 Nov 2026 12:22:08 +0000
Message-ID: <581730.patch.281336e7d893@nixpkgs.nixlore.dev>
In-Reply-To: <581730@nixpkgs.nixlore.dev>
References: <581730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581730/commits/281336e7d89311317a5401c2779997ea313be5f9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/pnpm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/pnpm/default.nix b/pkgs/development/tools/pnpm/default.nix
index 7f5df3a33832..503a525864a7 100644
--- a/pkgs/development/tools/pnpm/default.nix
+++ b/pkgs/development/tools/pnpm/default.nix
@@ -46,8 +46,8 @@ let
       ];
     };
     "10" = {
-      version = "10.34.7";
-      hash = "sha256-xyn2U44AXSNIiZEEZv0cTESv+wso6obZP8+IqhrvppQ=";
+      version = "10.34.10";
+      hash = "sha256-4eN5IR1SxVFXEhLBTsXe9d5mNMo4M+UiCIrg75t5a8k=";
     };
     "11" = {
       version = "11.27.0";
