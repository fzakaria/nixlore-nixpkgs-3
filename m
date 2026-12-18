From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] resterm: 1.18.3 -> 1.18.4
Date: Fri, 18 Dec 2026 18:26:28 +0000
Message-ID: <604342.patch.6e813df25559@nixpkgs.nixlore.dev>
In-Reply-To: <604342@nixpkgs.nixlore.dev>
References: <604342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604342/commits/6e813df255599a33789196567205b1dcb132e84c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/resterm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/resterm/package.nix b/pkgs/by-name/re/resterm/package.nix
index fbbf379bfc61..af8ff6f2a030 100644
--- a/pkgs/by-name/re/resterm/package.nix
+++ b/pkgs/by-name/re/resterm/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "resterm";
-  version = "1.18.3";
+  version = "1.18.4";
 
   src = fetchFromGitHub {
     owner = "unkn0wn-root";
     repo = "resterm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-v63/qqK/U9yBNL29NDrlriC+Te0PpMEju5ch1KP95DU=";
+    hash = "sha256-RD07xxwjU4SHEDVjDJcsiLl3mpbVBcVyOqEk0odNnb0=";
   };
 
   vendorHash = "sha256-zkMcKNQPjM6IlnkttYfCwLhttVV9d56/DPN03JUen8E=";
