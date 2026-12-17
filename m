From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_26: 26.15.0 -> 26.15.1
Date: Thu, 17 Dec 2026 14:13:42 +0000
Message-ID: <603785.patch.20db61456a9f@nixpkgs.nixlore.dev>
In-Reply-To: <603785@nixpkgs.nixlore.dev>
References: <603785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603785/commits/20db61456a9f9932d9a7e928c5f0d727d8049195
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 611f667e3964bf6fb3bd7f1e7e92051155cbb303)
---
 pkgs/development/web/nodejs/v26.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v26.nix b/pkgs/development/web/nodejs/v26.nix
index df6e74e1d3a4..81cf2385b7eb 100644
--- a/pkgs/development/web/nodejs/v26.nix
+++ b/pkgs/development/web/nodejs/v26.nix
@@ -23,8 +23,8 @@ let
       [ ];
 in
 buildNodejs {
-  version = "26.15.0";
-  sha256 = "b41e7fba2d7ecb25d3a6155bb6a4308023ac1df783e05ae078d3e24340235f4b";
+  version = "26.15.1";
+  sha256 = "d8c56403ffefb6540335541eb03261a3bb107ada6f4f5798b39890f35556e1f7";
   patches =
     (lib.optional (!(stdenv.hostPlatform.emulatorAvailable buildPackages)) (fetchpatch2 {
       url = "https://raw.githubusercontent.com/buildroot/buildroot/2f0c31bffdb59fb224387e35134a6d5e09a81d57/package/nodejs/nodejs-src/0003-include-obj-name-in-shared-intermediate.patch";
