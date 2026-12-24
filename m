From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] vm-curator: 1.5.0 -> 1.5.2
Date: Thu, 24 Dec 2026 09:07:19 +0000
Message-ID: <606823.patch.d8fe9d0da663@nixpkgs.nixlore.dev>
In-Reply-To: <606823@nixpkgs.nixlore.dev>
References: <606823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606823/commits/d8fe9d0da663738e5e1767e3989d0b245428bf67
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vm/vm-curator/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vm/vm-curator/package.nix b/pkgs/by-name/vm/vm-curator/package.nix
index 6f879e5d9347..60ad0da864ae 100644
--- a/pkgs/by-name/vm/vm-curator/package.nix
+++ b/pkgs/by-name/vm/vm-curator/package.nix
@@ -10,17 +10,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "vm-curator";
-  version = "1.5.0";
+  version = "1.5.2";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "mroboff";
     repo = "vm-curator";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Yy2G8QKeqSy9BPuCK2mN9DvJhWXP2goEit+/d3ilMKM=";
+    hash = "sha256-URiDP+2o9U4E0O8DGrWSkgifxd9rq4mImjMyaNyLfqw=";
   };
 
-  cargoHash = "sha256-hTytwrh3QmDa/nZDMIggWElymJvYt75S893/buXlkfU=";
+  cargoHash = "sha256-6O7FPvxZg3CLtF4P8+cIZqBmBL+AGrnVvUKCX/cJGO8=";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ udev ];
