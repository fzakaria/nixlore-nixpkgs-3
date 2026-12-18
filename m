From: "Wolfgang Meier" <womeier@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] rocqPackages.CertiRocq: mention C and WebAssembly targets in description
Date: Fri, 18 Dec 2026 10:28:03 +0000
Message-ID: <604141.patch.371531d7fd79@nixpkgs.nixlore.dev>
In-Reply-To: <604141@nixpkgs.nixlore.dev>
References: <604141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604141/commits/371531d7fd79468e51b13bc9eb5e2b08a3c3f2c4
X-GitHub-Login: womeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218102803.2zAcjsTyN_b3zgG7OLjuosU3YdRAA0_fu8tXy3vaYh0@z>

---
 pkgs/development/rocq-modules/CertiRocq/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/rocq-modules/CertiRocq/default.nix b/pkgs/development/rocq-modules/CertiRocq/default.nix
index 2d8b2571332d..8580c6c1f610 100644
--- a/pkgs/development/rocq-modules/CertiRocq/default.nix
+++ b/pkgs/development/rocq-modules/CertiRocq/default.nix
@@ -50,7 +50,7 @@ let
   packages = {
     core = {
       pname = "CertiRocq";
-      description = "Verified compiler for Rocq, optimized plugin and C runtime";
+      description = "Verified compiler from Rocq to C and WebAssembly";
       deps = [ ];
     };
     vanilla = {
