From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh-vi-mode: 0.13.0 -> 0.14.0
Date: Tue, 22 Dec 2026 12:27:17 +0000
Message-ID: <605968.patch.eb1b45150a66@nixpkgs.nixlore.dev>
In-Reply-To: <605968@nixpkgs.nixlore.dev>
References: <605968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605968/commits/eb1b45150a66b35b3fa3227c8050b6e20c967643
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsh-vi-mode/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zs/zsh-vi-mode/package.nix b/pkgs/by-name/zs/zsh-vi-mode/package.nix
index 506f29253867..37e1377f5f6b 100644
--- a/pkgs/by-name/zs/zsh-vi-mode/package.nix
+++ b/pkgs/by-name/zs/zsh-vi-mode/package.nix
@@ -6,13 +6,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "zsh-vi-mode";
-  version = "0.13.0";
+  version = "0.14.0";
 
   src = fetchFromGitHub {
     owner = "jeffreytse";
     repo = "zsh-vi-mode";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZIg6LC2q0Er5g1cqoFjxx3q6lqHDSSw0G+h6okNRrzw=";
+    hash = "sha256-wqgOQ5oN/Lq2XKWYmRCNxRBXojK7Fx9TtewTZulnl5c=";
   };
 
   __structuredAttrs = true;
