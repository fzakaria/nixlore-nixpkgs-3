From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] balena-cli: 25.2.44 -> 26.3.3
Date: Sun, 06 Dec 2026 21:58:33 +0000
Message-ID: <598480.patch.8ec552bc41c5@nixpkgs.nixlore.dev>
In-Reply-To: <598480@nixpkgs.nixlore.dev>
References: <598480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598480/commits/8ec552bc41c511a193fde186bd2feb43f14972c8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/balena-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/balena-cli/package.nix b/pkgs/by-name/ba/balena-cli/package.nix
index d0423645dd11..fcb6270b9a89 100644
--- a/pkgs/by-name/ba/balena-cli/package.nix
+++ b/pkgs/by-name/ba/balena-cli/package.nix
@@ -13,16 +13,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "balena-cli";
-  version = "25.2.44";
+  version = "26.3.3";
 
   src = fetchFromGitHub {
     owner = "balena-io";
     repo = "balena-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OqNVx1+dc5FljalQYGQKZmxXPzGOk6ceFuJI+lCPivk=";
+    hash = "sha256-TkamChvicaVzTYFRRw592gjW2xuW4zIn/qErdX8WV78=";
   };
 
-  npmDepsHash = "sha256-lcFYbJmSJt2aDQ/ZmyNqRLgHBZoSsk1e/q6LR9wSfgg=";
+  npmDepsHash = "sha256-951VaF2symmMRNnC6q5Vyi4hkewEcDV/4r9qxyM+JUM=";
 
   makeCacheWritable = true;
 
