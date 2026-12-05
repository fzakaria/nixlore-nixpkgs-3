From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] civicrm: 6.20.1 -> 6.21.2
Date: Sat, 05 Dec 2026 02:57:52 +0000
Message-ID: <597772.patch.9b95fd480f64@nixpkgs.nixlore.dev>
In-Reply-To: <597772@nixpkgs.nixlore.dev>
References: <597772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597772/commits/9b95fd480f643c18f72f8a41cbd37645080b1643
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205025752.DcgEZskuGRv_3umTBTwpL_1lPZmN_s6RjE8cz3mGMDg@z>

---
 pkgs/by-name/ci/civicrm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ci/civicrm/package.nix b/pkgs/by-name/ci/civicrm/package.nix
index 7a240d0798e6..d515b27be484 100644
--- a/pkgs/by-name/ci/civicrm/package.nix
+++ b/pkgs/by-name/ci/civicrm/package.nix
@@ -6,7 +6,7 @@
 }:
 php.buildComposerProject2 (finalAttrs: {
   pname = "civicrm-core";
-  version = "6.20.1";
+  version = "6.21.2";
   __structuredAttrs = true;
   strictDeps = true;
   dontUnpack = false;
@@ -15,10 +15,10 @@ php.buildComposerProject2 (finalAttrs: {
     owner = "civicrm";
     repo = "civicrm-core";
     tag = finalAttrs.version;
-    hash = "sha256-AaKnOxOxbLIkh/EdQTHRqHAI9AHKpN1tO+ZmBYASF1g=";
+    hash = "sha256-tpM9QXGdV2kOA43udg9Vd2fbGu2h4YPqBW+77tu5rvo=";
   };
 
-  vendorHash = "sha256-/EQPRGwGOscELXTaelfgo7WjdUuiQ+k4VNqwBb/orzQ=";
+  vendorHash = "sha256-cnP6RapTq0ksQF23tZfNououhsCuReUMrpTvdreQQdE=";
 
   installPhase = ''
     runHook preInstall
