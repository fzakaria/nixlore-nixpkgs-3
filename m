From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] openfga: add anish to maintainers
Date: Sat, 17 Oct 2026 06:12:08 +0000
Message-ID: <575139.patch.8d48a09e6777@nixpkgs.nixlore.dev>
In-Reply-To: <575139@nixpkgs.nixlore.dev>
References: <575139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575139/commits/8d48a09e677743010bae1067c5af9c14c2ef8a92
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/op/openfga/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openfga/package.nix b/pkgs/by-name/op/openfga/package.nix
index 00214818ca5b..0c5c68acfefa 100644
--- a/pkgs/by-name/op/openfga/package.nix
+++ b/pkgs/by-name/op/openfga/package.nix
@@ -49,6 +49,9 @@ buildGoModule (finalAttrs: {
     homepage = "https://openfga.dev/";
     license = lib.licenses.asl20;
     mainProgram = "openfga";
-    maintainers = with lib.maintainers; [ jlesquembre ];
+    maintainers = with lib.maintainers; [
+      jlesquembre
+      anish
+    ];
   };
 })
