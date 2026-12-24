From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wdt: 1.27.1612021-unstable-2026-11-12 -> 1.27.1612021-unstable-2026-12-16
Date: Thu, 24 Dec 2026 22:00:57 +0000
Message-ID: <607061.patch.46b1c85004a7@nixpkgs.nixlore.dev>
In-Reply-To: <607061@nixpkgs.nixlore.dev>
References: <607061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607061/commits/46b1c85004a784da16d9cfa192bc746e5d2fb679
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wd/wdt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wd/wdt/package.nix b/pkgs/by-name/wd/wdt/package.nix
index 3744eabf4c40..6b7fbd0260da 100644
--- a/pkgs/by-name/wd/wdt/package.nix
+++ b/pkgs/by-name/wd/wdt/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation {
   pname = "wdt";
-  version = "1.27.1612021-unstable-2026-11-12";
+  version = "1.27.1612021-unstable-2026-12-16";
 
   src = fetchFromGitHub {
     owner = "meta";
     repo = "wdt";
-    rev = "53782c6ef42d03dfca84f5e89de3d114521ecad7";
-    hash = "sha256-dj+PDi9gxKgYhRRBpqEQlBFEnqtxpdOHLqqrT2LbJhk=";
+    rev = "38bd0b04c2a834630487610fcaf3e51819afdacd";
+    hash = "sha256-K/R+/3AyjZcZ4goS3jRCU8VsJzouMONRZ76N8k9DbNg=";
   };
 
   nativeBuildInputs = [ cmake ];
