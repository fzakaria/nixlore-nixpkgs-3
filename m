From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claude-powerline: 1.34.0 -> 1.34.1
Date: Fri, 01 Jan 2027 20:46:37 +0000
Message-ID: <610279.patch.a25be55b6851@nixpkgs.nixlore.dev>
In-Reply-To: <610279@nixpkgs.nixlore.dev>
References: <610279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610279/commits/a25be55b6851c37d36c566eaf816717ac5c72334
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/claude-powerline/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/claude-powerline/package.nix b/pkgs/by-name/cl/claude-powerline/package.nix
index 18a4201760d3..2b73ec65489e 100644
--- a/pkgs/by-name/cl/claude-powerline/package.nix
+++ b/pkgs/by-name/cl/claude-powerline/package.nix
@@ -7,13 +7,13 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "claude-powerline";
-  version = "1.34.0";
+  version = "1.34.1";
 
   src = fetchFromGitHub {
     owner = "Owloops";
     repo = "claude-powerline";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KpDqob7RONJHHIS9q2pFAVCkO84XXPi+40P3WrNRHdA=";
+    hash = "sha256-eAUne2QlnMVtQ4hfwZ0O+ULkQQqTXFRPMFCJGEhQej0=";
   };
 
   npmDepsHash = "sha256-8j8h3Z+drIWzEKyCO4Bkyy07YulyBQcEPA75BIynjYc=";
