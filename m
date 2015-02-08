From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] haskell-MoeDict: build succeeds now
Date: Sun, 08 Feb 2015 19:22:48 +0000
Message-ID: <6237.patch.fca0ba87b3fd@nixpkgs.nixlore.dev>
In-Reply-To: <6237@nixpkgs.nixlore.dev>
References: <6237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6237/commits/fca0ba87b3fde233a2be0cce45ddbd720ee26727
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 45de68c1471b..457563744c3a 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -420,9 +420,6 @@ self: super: {
   # https://github.com/haskell-hub/hub-src/issues/24
   hub = markBrokenVersion "1.4.0" super.hub;
 
-  # https://github.com/audreyt/MoeDict.hs/issues/1
-  MoeDict = markBrokenVersion "0.0.1" super.MoeDict;
-
   # https://github.com/pixbi/duplo/issues/25
   duplo = dontCheck super.duplo;
 
