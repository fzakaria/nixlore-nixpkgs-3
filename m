From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snpguest: 0.11.0 -> 0.12.0
Date: Mon, 28 Dec 2026 20:24:21 +0000
Message-ID: <608647.patch.5ebedfed43c5@nixpkgs.nixlore.dev>
In-Reply-To: <608647@nixpkgs.nixlore.dev>
References: <608647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608647/commits/5ebedfed43c5672751e3e1f2c7849dd701ff9998
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snpguest/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sn/snpguest/package.nix b/pkgs/by-name/sn/snpguest/package.nix
index 966d971e18a9..19769a8f2a86 100644
--- a/pkgs/by-name/sn/snpguest/package.nix
+++ b/pkgs/by-name/sn/snpguest/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "snpguest";
-  version = "0.11.0";
+  version = "0.12.0";
 
   src = fetchFromGitHub {
     owner = "virtee";
     repo = "snpguest";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CHRriFuQEdLFWt01olylc4rakws9i4o42vvaLoQLaCQ=";
+    hash = "sha256-BLd/oO0j0U60jIPjWAl5PbAE6g3PmevZldyAavPcSGY=";
   };
 
-  cargoHash = "sha256-2PYyR66q4cdeM6bQ5wcX7dYMseumW/Z+5DyJNNuDxFA=";
+  cargoHash = "sha256-9X0ff6U8nUJIcR6nY5Wm5YYuOWSd5deY2z4YnmUq9J4=";
 
   nativeBuildInputs = [ pkg-config ];
 
