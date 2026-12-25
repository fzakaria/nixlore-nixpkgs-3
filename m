From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] auto-editor: 31.12.0 -> 31.13.0
Date: Fri, 25 Dec 2026 07:40:22 +0000
Message-ID: <607138.patch.64084161dfb3@nixpkgs.nixlore.dev>
In-Reply-To: <607138@nixpkgs.nixlore.dev>
References: <607138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607138/commits/64084161dfb35dec1a4e6e4a08d89ccf828da542
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225074022.HsT9w5E6mCdWkWc56FsGfGLZ4HDphsoNHz8xwulcAuY@z>

---
 pkgs/by-name/au/auto-editor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/au/auto-editor/package.nix b/pkgs/by-name/au/auto-editor/package.nix
index 0d167954fe0f..cceea9548326 100644
--- a/pkgs/by-name/au/auto-editor/package.nix
+++ b/pkgs/by-name/au/auto-editor/package.nix
@@ -20,13 +20,13 @@
 
 buildNimPackage rec {
   pname = "auto-editor";
-  version = "31.12.0";
+  version = "31.13.0";
 
   src = fetchFromGitHub {
     owner = "WyattBlue";
     repo = "auto-editor";
     tag = version;
-    hash = "sha256-Su1b6Jb1AWQtE3Rb6neeUdL2Eq7K6kyqxINtqZIp7Rg=";
+    hash = "sha256-vI+aTjv2ozeZ6W/dR5f0YEVNlYwnunivTUEzBb2jU2A=";
   };
 
   lockFile = ./lock.json;
