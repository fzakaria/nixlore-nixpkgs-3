From: "Thor A. Hopland" <thorhop@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] Fixed snafu
Date: Sun, 08 Feb 2015 19:22:28 +0000
Message-ID: <6237.patch.a11c79853dc4@nixpkgs.nixlore.dev>
In-Reply-To: <6237@nixpkgs.nixlore.dev>
References: <6237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6237/commits/a11c79853dc46828a64a41cebb0ab8eabee5af5f
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9dfdba003a54..bb9d2c2c7e78 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2698,7 +2698,7 @@ let
     stdenv = overrideCC stdenv gcc49;
   };
 
-  touchegg = callPackage = ../tools/inputmethods/touchegg { };
+  touchegg = callPackage ../tools/inputmethods/touchegg { };
 
   torsocks = callPackage ../tools/security/tor/torsocks.nix { };
 
