From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qlever-control: fix build
Date: Sat, 26 Dec 2026 09:36:15 +0000
Message-ID: <607569.patch.cbe7d1284885@nixpkgs.nixlore.dev>
In-Reply-To: <607569@nixpkgs.nixlore.dev>
References: <607569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607569/commits/cbe7d12848853042f159cbee2b2fd09c5b0201c2
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ql/qlever-control/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ql/qlever-control/package.nix b/pkgs/by-name/ql/qlever-control/package.nix
index 6ee92e68d7a2..6f23f0c9b84c 100644
--- a/pkgs/by-name/ql/qlever-control/package.nix
+++ b/pkgs/by-name/ql/qlever-control/package.nix
@@ -5,7 +5,7 @@
   nixosTests,
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
-  pname = "qlever-control";
+  pname = "qlever";
   version = "0.6.0";
   pyproject = true;
 
