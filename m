From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simgear: 2024.1.7 -> 2024.1.8
Date: Wed, 16 Dec 2026 01:17:30 +0000
Message-ID: <603018.patch.b13fdfa47190@nixpkgs.nixlore.dev>
In-Reply-To: <603018@nixpkgs.nixlore.dev>
References: <603018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603018/commits/b13fdfa4719014186da35ceb2b63d5ef97cbdd19
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simgear/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/simgear/package.nix b/pkgs/by-name/si/simgear/package.nix
index 69508c14f92a..4433faead288 100644
--- a/pkgs/by-name/si/simgear/package.nix
+++ b/pkgs/by-name/si/simgear/package.nix
@@ -30,13 +30,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "simgear";
-  version = "2024.1.7";
+  version = "2024.1.8";
 
   src = fetchFromGitLab {
     owner = "flightgear";
     repo = "simgear";
     tag = finalAttrs.version;
-    hash = "sha256-GC8cAUREtdXZHgx6pxxbU3MhhMe3mhpGeO4ieS8XibI=";
+    hash = "sha256-GkkYiLhqoHugqNCuieyTCTDH9iBqHnmwsCOcBChE+fw=";
   };
 
   nativeBuildInputs = [ cmake ];
