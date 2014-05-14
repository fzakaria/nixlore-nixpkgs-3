From: "chris rooney" <christopher.j.rooney@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Register expression for fay-text in catalog.
Date: Wed, 14 May 2014 21:18:58 +0000
Message-ID: <2647.patch.cc51572bd593@nixpkgs.nixlore.dev>
In-Reply-To: <2647@nixpkgs.nixlore.dev>
References: <2647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2647/commits/cc51572bd593c1343f15a96589bc8a6c2a630960
X-GitHub-Login: crooney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haskell-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 2d5f37c536e4..8c7ccdaaf448 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -698,6 +698,8 @@ self : let callPackage = x : y : modifyPrio (newScope self x y); in
 
   fayBase = callPackage ../development/libraries/haskell/fay-base {};
 
+  fayText = callPackage ../development/libraries/haskell/fay-text {};
+
   fdoNotify = callPackage ../development/libraries/haskell/fdo-notify {};
 
   filepath_1_3_0_2 = callPackage ../development/libraries/haskell/filepath/1.3.0.2.nix {};
