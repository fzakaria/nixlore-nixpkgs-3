From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.firefly-iii: Changed known password for different one so that nixos test does not fail
Date: Thu, 17 Dec 2026 22:20:00 +0000
Message-ID: <603969.patch.72adce8a16a9@nixpkgs.nixlore.dev>
In-Reply-To: <603969@nixpkgs.nixlore.dev>
References: <603969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603969/commits/72adce8a16a9126f1b2fa7373ea366447dbdd4de
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3721b0bf0cd0af12da0495743a06d04c19b146ae)
---
 nixos/tests/firefly-iii.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/firefly-iii.nix b/nixos/tests/firefly-iii.nix
index 679ca304b617..99438346c7f8 100644
--- a/nixos/tests/firefly-iii.nix
+++ b/nixos/tests/firefly-iii.nix
@@ -2,7 +2,7 @@
 
 let
   db-pass = "Test2Test2";
-  app-key = "TestTestTestTestTestTestTestTest";
+  app-key = "NixosTestNixosTestNixosTestNixos";
 in
 {
   name = "firefly-iii";
