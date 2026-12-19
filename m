From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drm_info: 2.10.0 -> 2.11.0
Date: Sat, 19 Dec 2026 21:57:31 +0000
Message-ID: <604818.patch.f4f009d8f1ad@nixpkgs.nixlore.dev>
In-Reply-To: <604818@nixpkgs.nixlore.dev>
References: <604818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604818/commits/f4f009d8f1adcb99447008fe85977fdc5eacac14
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drm_info/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dr/drm_info/package.nix b/pkgs/by-name/dr/drm_info/package.nix
index 2c4d0deff321..cf70eb8cf292 100644
--- a/pkgs/by-name/dr/drm_info/package.nix
+++ b/pkgs/by-name/dr/drm_info/package.nix
@@ -15,14 +15,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "drm_info";
-  version = "2.10.0";
+  version = "2.11.0";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "emersion";
     repo = "drm_info";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-QKF0frDPelwHOzf3r0tzSo7i1WfGhcFGJfxf2bj1+OE=";
+    hash = "sha256-RFyTIWQ9ZYejnkpmPvwkFpMQJ3bmRy74dOLsd0a8nsE=";
   };
 
   strictDeps = true;
