From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/16] swtpm: 0.10.1-unstable-2026-05-21 -> 0.10.2-unstable-2026-12-18
Date: Thu, 10 Dec 2026 21:06:06 +0000
Message-ID: <600497.patch.811d527e21d2@nixpkgs.nixlore.dev>
In-Reply-To: <600497@nixpkgs.nixlore.dev>
References: <600497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600497/commits/811d527e21d2805a755acb40e0d33db1816680e7
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff: https://github.com/stefanberger/swtpm/compare/89a67f3d4070887a1ab86ca641f8da13529c54b7...9a32612d9841a7911118ffb78a639c71af95c29b
(cherry picked from commit 805a9ffa8d247c09ff313933db54ac266663c887)
---
 pkgs/by-name/sw/swtpm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sw/swtpm/package.nix b/pkgs/by-name/sw/swtpm/package.nix
index 054b7860d3d2..aff5a34b53d9 100644
--- a/pkgs/by-name/sw/swtpm/package.nix
+++ b/pkgs/by-name/sw/swtpm/package.nix
@@ -29,13 +29,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "swtpm";
-  version = "0.10.1-unstable-2026-05-21"; # fuse3 support, switch to openssl
+  version = "0.10.2-unstable-2026-12-18"; # fuse3 support, switch to openssl
 
   src = fetchFromGitHub {
     owner = "stefanberger";
     repo = "swtpm";
-    rev = "89a67f3d4070887a1ab86ca641f8da13529c54b7";
-    hash = "sha256-ebVfzKloJGmiaguxtcPC/MUuOQYzxIZDdi/0oEGXJ64=";
+    rev = "9a32612d9841a7911118ffb78a639c71af95c29b";
+    hash = "sha256-aclbmXa7Djk1l9hwzbHQABDlx5DE+IVvWGRdS0B//Qo=";
   };
 
   nativeBuildInputs = [
