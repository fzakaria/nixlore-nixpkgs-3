From: "Dario Bertini" <berdario@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] BerkeleyDB 5.3 is under the Sleepycat license, not AGPL
Date: Mon, 16 Oct 2017 23:16:36 +0000
Message-ID: <30489.patch.5850b243ea88@nixpkgs.nixlore.dev>
In-Reply-To: <30489@nixpkgs.nixlore.dev>
References: <30489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30489/commits/5850b243ea883db4bd175a43b217d223c3883de8
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/db/db-5.3.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/db/db-5.3.nix b/pkgs/development/libraries/db/db-5.3.nix
index d1d3c953fc9f..066eca4e63d8 100644
--- a/pkgs/development/libraries/db/db-5.3.nix
+++ b/pkgs/development/libraries/db/db-5.3.nix
@@ -3,6 +3,5 @@
 import ./generic.nix (args // rec {
   version = "5.3.28";
   sha256 = "0a1n5hbl7027fbz5lm0vp0zzfp1hmxnz14wx3zl9563h83br5ag0";
-  license = stdenv.lib.licenses.agpl3;
   extraPatches = [ ./clang-5.3.patch ];
 })
