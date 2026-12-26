From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/81] ananicy-rules-cachyos: 0-unstable-2026-11-22 -> 0-unstable-2026-12-25
Date: Sat, 26 Dec 2026 17:02:57 +0000
Message-ID: <607698.patch.4aeee4f43e2f@nixpkgs.nixlore.dev>
In-Reply-To: <607698@nixpkgs.nixlore.dev>
References: <607698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607698/commits/4aeee4f43e2f12370a0ab3cf2f5733a2b36a6ef3
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ananicy-rules-cachyos/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/ananicy-rules-cachyos/package.nix b/pkgs/by-name/an/ananicy-rules-cachyos/package.nix
index 3a7086c85ba2..b3f18c2e5cc6 100644
--- a/pkgs/by-name/an/ananicy-rules-cachyos/package.nix
+++ b/pkgs/by-name/an/ananicy-rules-cachyos/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "ananicy-rules-cachyos";
-  version = "0-unstable-2026-11-22";
+  version = "0-unstable-2026-12-25";
 
   src = fetchFromGitHub {
     owner = "CachyOS";
     repo = "ananicy-rules";
-    rev = "a781d2c5d962c375ba189dec49f6e6633eaebc5a";
-    hash = "sha256-5Hl/yLXgc0Mk26K3zFkJFL6YQqP6n1Yn8Sz2ZmdS2sY=";
+    rev = "fc705596091ce1eef82a68943951f0e649e0bb3e";
+    hash = "sha256-eaJV/REI/X8mrYuCrbCQuuseHMUpVQKJwrl1AGpQVnw=";
   };
 
   dontConfigure = true;
