From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_27: 27.0.0-alpha.0.3.0 -> 27.0.0-alpha.0.4.0
Date: Thu, 17 Dec 2026 18:22:01 +0000
Message-ID: <603876.patch.66d7267aecaa@nixpkgs.nixlore.dev>
In-Reply-To: <603876@nixpkgs.nixlore.dev>
References: <603876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603876/commits/66d7267aecaa829f9c75b303de5551401e0ee917
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4e67a4fa088b6df63567902ca8b92ac4c5c6d9f0)
---
 pkgs/development/web/nodejs/v27.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v27.nix b/pkgs/development/web/nodejs/v27.nix
index b0a196646db2..741367b112f0 100644
--- a/pkgs/development/web/nodejs/v27.nix
+++ b/pkgs/development/web/nodejs/v27.nix
@@ -19,8 +19,8 @@ let
       [ ];
 in
 buildNodejs {
-  version = "27.0.0-alpha.0.3.0";
-  sha256 = "88f3eca2fff741d81d26eb11876b1e2979732b73d14ddac4dd6f8bf49e7d2eda";
+  version = "27.0.0-alpha.0.4.0";
+  sha256 = "50455618dc92a954844acc0a8f8a3424f44940caf6f32206fe84a5a4c16744d9";
   patches =
     (lib.optional (!(stdenv.hostPlatform.emulatorAvailable buildPackages)) (fetchpatch2 {
       url = "https://raw.githubusercontent.com/buildroot/buildroot/2f0c31bffdb59fb224387e35134a6d5e09a81d57/package/nodejs/nodejs-src/0003-include-obj-name-in-shared-intermediate.patch";
