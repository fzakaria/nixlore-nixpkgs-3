From: "Eelco Dolstra" <eelco.dolstra@logicblox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] Drop non-existent boostFull from release-small.nix
Date: Sun, 17 Feb 2013 22:57:23 +0000
Message-ID: <321.patch.886ed14f0df3@nixpkgs.nixlore.dev>
In-Reply-To: <321@nixpkgs.nixlore.dev>
References: <321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321/commits/886ed14f0df3f1bc34e8f03b4c11e92a5d9d59a9
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-small.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/release-small.nix b/pkgs/top-level/release-small.nix
index 8003ad32105e..56c6e1f987dc 100644
--- a/pkgs/top-level/release-small.nix
+++ b/pkgs/top-level/release-small.nix
@@ -31,7 +31,6 @@ with (import ./release-lib.nix);
   binutils = linux;
   bind = linux;
   bison26 = linux;
-  boostFull = all;
   bsdiff = all;
   bzip2 = all;
   classpath = linux;
