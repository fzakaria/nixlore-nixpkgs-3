From: "ash" <x-hv2j5@keysmash.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] capacities: remove keysmashes from maintainers
Date: Sat, 19 Dec 2026 20:05:16 +0000
Message-ID: <604782.patch.98c49d2eee94@nixpkgs.nixlore.dev>
In-Reply-To: <604782@nixpkgs.nixlore.dev>
References: <604782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604782/commits/98c49d2eee94fe493ed1d91e7c035e0464c0a180
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/capacities/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/capacities/package.nix b/pkgs/by-name/ca/capacities/package.nix
index e60b07b79b33..6bc3b19ad94c 100644
--- a/pkgs/by-name/ca/capacities/package.nix
+++ b/pkgs/by-name/ca/capacities/package.nix
@@ -50,6 +50,6 @@ appimageTools.wrapType2 (finalAttrs: {
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
     license = lib.licenses.unfree;
     mainProgram = "capacities";
-    maintainers = [ lib.maintainers.keysmashes ];
+    maintainers = [ ];
   };
 })
