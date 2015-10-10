From: "Nicolas B. Pierron" <nicolas.b.pierron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add references to pkgsFun amd mkOverride for overridePackages in all-packages.nix
Date: Sat, 10 Oct 2015 17:50:44 +0000
Message-ID: <10307.patch.2c5a9493fe62@nixpkgs.nixlore.dev>
In-Reply-To: <10307@nixpkgs.nixlore.dev>
References: <10307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10307/commits/2c5a9493fe62b3b4385d2e2d1556de25991e787c
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6a863949346d..dd7c3af2018d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29,6 +29,10 @@
   # argument.  Otherwise, it's read from $NIXPKGS_CONFIG or
   # ~/.nixpkgs/config.nix.
   config
+
+, # These are used by overridePackages
+  mkOverrides
+, pkgsFun
 }:
 
 let
