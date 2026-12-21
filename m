From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freediameter: 1.6.0-unstable-2026-11-29 -> 2.0.1-unstable-2026-12-16
Date: Mon, 21 Dec 2026 09:17:36 +0000
Message-ID: <605395.patch.c28519b4254a@nixpkgs.nixlore.dev>
In-Reply-To: <605395@nixpkgs.nixlore.dev>
References: <605395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605395/commits/c28519b4254a642a20402c3716ab88392106e2e2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 61e2f8065cedc6fa75c3ad749f9709e38b3ad80f)
---
 pkgs/by-name/fr/freediameter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/freediameter/package.nix b/pkgs/by-name/fr/freediameter/package.nix
index 73a853aeb42a..5ec99d5c0aaa 100644
--- a/pkgs/by-name/fr/freediameter/package.nix
+++ b/pkgs/by-name/fr/freediameter/package.nix
@@ -14,13 +14,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "freediameter";
-  version = "1.6.0-unstable-2026-11-29";
+  version = "2.0.1-unstable-2026-12-16";
 
   src = fetchFromGitHub {
     owner = "freeDiameter";
     repo = "freeDiameter";
-    rev = "04cb69730fce0d9a58956ee798543a8127287e71";
-    hash = "sha256-PQLGJbSKX+1pdPsPIg+Dp5pMgBs62A0jeUB7zvYguiw=";
+    rev = "0014585ccca74dd59a8adeff885b23e9ed5ded71";
+    hash = "sha256-UrOjd1X/DKxi7zKwMkfzNNeRu7Ab663AggCC87rIPBc=";
   };
 
   strictDeps = true;
