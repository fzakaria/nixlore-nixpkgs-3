From: "Chen Pan" <pan0xc@foxmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] resources: add upstream MR reference
Date: Sun, 08 Nov 2026 08:28:47 +0000
Message-ID: <584860.patch.4c7b301a730b@nixpkgs.nixlore.dev>
In-Reply-To: <584860@nixpkgs.nixlore.dev>
References: <584860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584860/commits/4c7b301a730b991923e52f7a2d6b31a7c2325cd0
X-GitHub-Login: panc0x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261108082847.FFh8zCFX3ekpbu8W23wHeo0eprLaY3UvEy4zudmAsrQ@z>

---
 pkgs/by-name/re/resources/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/re/resources/package.nix b/pkgs/by-name/re/resources/package.nix
index 791380b7a3ce..81bba487c044 100644
--- a/pkgs/by-name/re/resources/package.nix
+++ b/pkgs/by-name/re/resources/package.nix
@@ -75,6 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   patches = [
+    # https://gitlab.gnome.org/GNOME/Incubator/resources/-/merge_requests/719
     ./fix-cgroup-detection.patch
   ];
 
