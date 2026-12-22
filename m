From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] livekit: 1.14.0 -> 1.14.1
Date: Tue, 22 Dec 2026 11:27:22 +0000
Message-ID: <605956.patch.eef5991e7e59@nixpkgs.nixlore.dev>
In-Reply-To: <605956@nixpkgs.nixlore.dev>
References: <605956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605956/commits/eef5991e7e595b6ad1657ea47a601844cd82570f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 233deaa5082e416ee6e3d2fb0839fab534246a5b)
---
 pkgs/by-name/li/livekit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/livekit/package.nix b/pkgs/by-name/li/livekit/package.nix
index 9e223186d6cb..d1faa375a031 100644
--- a/pkgs/by-name/li/livekit/package.nix
+++ b/pkgs/by-name/li/livekit/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "livekit";
-  version = "1.14.0";
+  version = "1.14.1";
 
   src = fetchFromGitHub {
     owner = "livekit";
     repo = "livekit";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-D1KKSnkfSazhBE6Ew/1rEDe4jz2ogz+BT7/f16pLyBE=";
+    hash = "sha256-SyrFOr1cy+d5JTgPfxPlt2It/OqQuEtV40Qd+LUWwF8=";
   };
 
-  vendorHash = "sha256-8yo4zfZ9RddZEv2MW9wV2OMWQ9n+u1au8lMG97/njOI=";
+  vendorHash = "sha256-4GoEE1NUD7e7P1MpO4VPUXTsAhJ1TdmK+DVJiI/GgPU=";
 
   subPackages = [ "cmd/server" ];
 
