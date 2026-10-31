From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghorg: 1.11.16 -> 1.11.19
Date: Sat, 31 Oct 2026 15:59:02 +0000
Message-ID: <581455.patch.b4bb79dbc545@nixpkgs.nixlore.dev>
In-Reply-To: <581455@nixpkgs.nixlore.dev>
References: <581455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581455/commits/b4bb79dbc5457371894d30918f48d7883b449beb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghorg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gh/ghorg/package.nix b/pkgs/by-name/gh/ghorg/package.nix
index 0e112b604310..39cd14c31b6b 100644
--- a/pkgs/by-name/gh/ghorg/package.nix
+++ b/pkgs/by-name/gh/ghorg/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "ghorg";
-  version = "1.11.16";
+  version = "1.11.19";
 
   src = fetchFromGitHub {
     owner = "gabrie30";
     repo = "ghorg";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gjEwl1MbITsXY6lSd18hJYOoZGYi6k4APiHeSdmnQYQ=";
+    hash = "sha256-RJjQQXrwjhJCf9w0mTyb0Eh1j8uio95+59hqGwBZSqE=";
   };
 
   doCheck = false;
