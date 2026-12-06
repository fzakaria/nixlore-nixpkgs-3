From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaookctl: 0-unstable-2026-11-26 -> 0-unstable-2026-12-09
Date: Sun, 06 Dec 2026 21:42:20 +0000
Message-ID: <598475.patch.f61059c7aa3a@nixpkgs.nixlore.dev>
In-Reply-To: <598475@nixpkgs.nixlore.dev>
References: <598475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598475/commits/f61059c7aa3ae09acce38725c3923465f5e8a3f7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yaookctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yaookctl/package.nix b/pkgs/by-name/ya/yaookctl/package.nix
index 9cf080716f2a..7c04e330b622 100644
--- a/pkgs/by-name/ya/yaookctl/package.nix
+++ b/pkgs/by-name/ya/yaookctl/package.nix
@@ -6,13 +6,13 @@
 }:
 python3.pkgs.buildPythonApplication {
   pname = "yaookctl";
-  version = "0-unstable-2026-11-26";
+  version = "0-unstable-2026-12-09";
 
   src = fetchFromGitLab {
     owner = "yaook";
     repo = "yaookctl";
-    rev = "2f80e460ec2f456c17edff05260bc1984b21dd7d";
-    hash = "sha256-YxZP6wpEp9YH2cWdZBHl2fudd9Ij6Frr8B7Cw4WpIwc=";
+    rev = "3deb8f42bf0e13ca03daf26bef38b25667356a10";
+    hash = "sha256-PTlP2d5QFhWrr/IstZPmr+n+0t+pxxWvpnGMyX8EhZw=";
   };
 
   pyproject = true;
