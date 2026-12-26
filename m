From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlint: fix build
Date: Sat, 26 Dec 2026 09:35:30 +0000
Message-ID: <607565.patch.be1d5cbba3a9@nixpkgs.nixlore.dev>
In-Reply-To: <607565@nixpkgs.nixlore.dev>
References: <607565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607565/commits/be1d5cbba3a990a3a212860020af2927ed5e24fd
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/gi/gitlint/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/gitlint/package.nix b/pkgs/by-name/gi/gitlint/package.nix
index c40e0448105d..7c80e95418fd 100644
--- a/pkgs/by-name/gi/gitlint/package.nix
+++ b/pkgs/by-name/gi/gitlint/package.nix
@@ -8,7 +8,7 @@
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
-  pname = "gitlint";
+  pname = "gitlint-core";
   version = "0.19.1";
   pyproject = true;
 
