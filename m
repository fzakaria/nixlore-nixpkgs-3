From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixos/{,tests/}unpackerr: add connor-grady as maintainer
Date: Sun, 01 Nov 2026 09:01:22 +0000
Message-ID: <581672.patch.8673fdb523a1@nixpkgs.nixlore.dev>
In-Reply-To: <581672@nixpkgs.nixlore.dev>
References: <581672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581672/commits/8673fdb523a1d330129e12741b2f32d8d027fac5
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261101090122.PNRujxtMDfhBKaOCawt4SvsH21s9OYwtnngpwNtaWEU@z>

---
 nixos/modules/services/misc/unpackerr.nix | 5 ++++-
 nixos/tests/unpackerr.nix                 | 5 ++++-
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/unpackerr.nix b/nixos/modules/services/misc/unpackerr.nix
index 710c44346b66..c85bc91dc799 100644
--- a/nixos/modules/services/misc/unpackerr.nix
+++ b/nixos/modules/services/misc/unpackerr.nix
@@ -98,5 +98,8 @@ in
     };
   };
 
-  meta.maintainers = with lib.maintainers; [ Wekuz ];
+  meta.maintainers = with lib.maintainers; [
+    connor-grady
+    Wekuz
+  ];
 }
diff --git a/nixos/tests/unpackerr.nix b/nixos/tests/unpackerr.nix
index d0a918f772a3..6e25ce1fb9dc 100644
--- a/nixos/tests/unpackerr.nix
+++ b/nixos/tests/unpackerr.nix
@@ -2,7 +2,10 @@
 
 {
   name = "unpackerr";
-  meta.maintainers = with lib.maintainers; [ Wekuz ];
+  meta.maintainers = with lib.maintainers; [
+    connor-grady
+    Wekuz
+  ];
 
   nodes.machine =
     { pkgs, ... }:
