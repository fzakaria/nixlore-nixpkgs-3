From: "Justin Humm" <justin.humm@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unifiStable: 5.12.66 -> 5.12.72
Date: Thu, 14 May 2020 20:08:54 +0000
Message-ID: <87841.patch.a2f39e2f6c76@nixpkgs.nixlore.dev>
In-Reply-To: <87841@nixpkgs.nixlore.dev>
References: <87841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87841/commits/a2f39e2f6c768d1209af89af229cc5378ffd9bc9
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/unifi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/unifi/default.nix b/pkgs/servers/unifi/default.nix
index 3d49d4d71b5b..56141be5f0ab 100644
--- a/pkgs/servers/unifi/default.nix
+++ b/pkgs/servers/unifi/default.nix
@@ -49,7 +49,7 @@ in {
   };
 
   unifiStable = generic {
-    version = "5.12.66";
-    sha256 = "119jdwk2ys3vzg9wa4h25rwgl6sjly6v52k1g1ycrq0bspzxdhm2";
+    version = "5.12.72";
+    sha256 = "00d7kxn3f1c0i4kg81hz2hf9bdbccb3d1zs7js414rpc5k3xg3kz";
   };
 }
