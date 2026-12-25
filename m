From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rose-pine-icon-theme: fix version
Date: Fri, 25 Dec 2026 23:40:19 +0000
Message-ID: <607446.patch.556c967d7719@nixpkgs.nixlore.dev>
In-Reply-To: <607446@nixpkgs.nixlore.dev>
References: <607446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607446/commits/556c967d77198556e53eef8b91c98da04710bbdd
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rose-pine-icon-theme/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ro/rose-pine-icon-theme/package.nix b/pkgs/by-name/ro/rose-pine-icon-theme/package.nix
index 1319ad938193..960c3d219dba 100644
--- a/pkgs/by-name/ro/rose-pine-icon-theme/package.nix
+++ b/pkgs/by-name/ro/rose-pine-icon-theme/package.nix
@@ -7,7 +7,7 @@
 
 stdenvNoCC.mkDerivation {
   pname = "rose-pine-icon-theme";
-  version = "unstable-2022-09-01";
+  version = "2.2.0-unstable-2022-09-01";
 
   src = fetchFromGitHub {
     owner = "rose-pine";
