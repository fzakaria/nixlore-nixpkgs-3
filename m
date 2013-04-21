From: "Jordi" <logann2019@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Add autocutsel to all-packages
Date: Sun, 21 Apr 2013 16:53:04 +0000
Message-ID: <474.patch.e140b6a4544f@nixpkgs.nixlore.dev>
In-Reply-To: <474@nixpkgs.nixlore.dev>
References: <474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474/commits/e140b6a4544f53e176623db69274488bedb93886
X-GitHub-Login: logann2019
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 60096ca007b5..269d4bb265d0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3043,6 +3043,8 @@ let
   autoconf = callPackage ../development/tools/misc/autoconf { };
 
   autoconf213 = callPackage ../development/tools/misc/autoconf/2.13.nix { };
+ 
+  autocutsel = callPackage ../tools/X11/autocutsel{ };
 
   automake = automake112x;
 
