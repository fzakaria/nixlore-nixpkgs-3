From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsite: 0.8.0-unstable-2026-12-18 -> 0.8.0-unstable-2026-12-23
Date: Sat, 02 Jan 2027 03:19:11 +0000
Message-ID: <610411.patch.2315b2d047ee@nixpkgs.nixlore.dev>
In-Reply-To: <610411@nixpkgs.nixlore.dev>
References: <610411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610411/commits/2315b2d047ee0f87fc714969f70681059991cf1c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pk/pkgsite/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pk/pkgsite/package.nix b/pkgs/by-name/pk/pkgsite/package.nix
index 92850499b90d..f940cb4a2988 100644
--- a/pkgs/by-name/pk/pkgsite/package.nix
+++ b/pkgs/by-name/pk/pkgsite/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule {
   pname = "pkgsite";
-  version = "0.8.0-unstable-2026-12-18";
+  version = "0.8.0-unstable-2026-12-23";
 
   src = fetchFromGitHub {
     owner = "golang";
     repo = "pkgsite";
-    rev = "44572397acc7d2e886c5ee92a653d97a7a825f01";
-    hash = "sha256-J+HZRfvSqiEjhCgOOFSZ0t12fn6rVhMk9QmuTST/xS4=";
+    rev = "f32d4cfe593b19075ab5183c10b9b2833c61e453";
+    hash = "sha256-wzKmUMpn/+rnm6lHzRwlbWWAhkhxiRnevYw0KuCX1WE=";
   };
 
   vendorHash = "sha256-xnqqqNrAYgbjS2M2z1EITNOdaBdP2kMfBsqhR+dhk/8=";
