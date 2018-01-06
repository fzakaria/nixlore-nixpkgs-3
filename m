From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] release-small: remove dead attribute aterm25, removed early 2016
Date: Sat, 06 Jan 2018 00:43:01 +0000
Message-ID: <33499.patch.5ead12ca2059@nixpkgs.nixlore.dev>
In-Reply-To: <33499@nixpkgs.nixlore.dev>
References: <33499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33499/commits/5ead12ca20595c837bd4efd574789e055894232a
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Removed in 393977d800b5a1be040e111fd6da3d52b007ee0d)
---
 pkgs/top-level/release-small.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/release-small.nix b/pkgs/top-level/release-small.nix
index be055ccb2852..8e95bdd92314 100644
--- a/pkgs/top-level/release-small.nix
+++ b/pkgs/top-level/release-small.nix
@@ -19,7 +19,6 @@ with import ./release-lib.nix { inherit supportedSystems; };
   aspell = all;
   at = linux;
   atlas = linux;
-  aterm25 = all;
   autoconf = all;
   automake = all;
   avahi = allBut cygwin;  # Cygwin builds fail
