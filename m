From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simplotask: 1.21.0 -> 1.22.0
Date: Mon, 28 Dec 2026 02:50:41 +0000
Message-ID: <608312.patch.30e2e9c42b78@nixpkgs.nixlore.dev>
In-Reply-To: <608312@nixpkgs.nixlore.dev>
References: <608312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608312/commits/30e2e9c42b78bebf0532c4b6bcb5e8550eb78194
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simplotask/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/simplotask/package.nix b/pkgs/by-name/si/simplotask/package.nix
index b3973e71c4d2..3662ad863bbb 100644
--- a/pkgs/by-name/si/simplotask/package.nix
+++ b/pkgs/by-name/si/simplotask/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "simplotask";
-  version = "1.21.0";
+  version = "1.22.0";
 
   src = fetchFromGitHub {
     owner = "umputun";
     repo = "spot";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+EkKpTPj8rZ5TWj3dsRkHQ+z31FenmIaTGx/5TikdX0=";
+    hash = "sha256-rVccUWlevGl0KMw88BC2iXy9A+pM5WsFeAvmSBJHcfo=";
   };
 
   vendorHash = null;
