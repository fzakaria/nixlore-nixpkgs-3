From: "qtnihyaku" <362062771+ippyaku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] helium-bin: add wini as maintainer
Date: Sun, 20 Dec 2026 13:54:43 +0000
Message-ID: <605069.patch.c12193ddae94@nixpkgs.nixlore.dev>
In-Reply-To: <605069@nixpkgs.nixlore.dev>
References: <605069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605069/commits/c12193ddae9405505744d8f4d71d325cb950081e
X-GitHub-Login: ippyaku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/helium-bin/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/he/helium-bin/package.nix b/pkgs/by-name/he/helium-bin/package.nix
index ea1dc541ddc9..8b905e00b05f 100644
--- a/pkgs/by-name/he/helium-bin/package.nix
+++ b/pkgs/by-name/he/helium-bin/package.nix
@@ -251,7 +251,10 @@ stdenv.mkDerivation (finalAttrs: {
           gpl3Only
           bsd3
         ];
-    maintainers = with lib.maintainers; [ ippyaku ];
+    maintainers = with lib.maintainers; [
+      ippyaku
+      wini
+    ];
     platforms = builtins.attrNames sources;
     mainProgram = "helium";
   };
