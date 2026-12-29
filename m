From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] werf: 3.14.0 -> 3.17.0
Date: Tue, 29 Dec 2026 11:04:16 +0000
Message-ID: <608878.patch.adff35c7dc7d@nixpkgs.nixlore.dev>
In-Reply-To: <608878@nixpkgs.nixlore.dev>
References: <608878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608878/commits/adff35c7dc7db5568e90d85e9d967a964ab4cee8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/werf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/we/werf/package.nix b/pkgs/by-name/we/werf/package.nix
index 3b9a6723daaf..a5cef32a58ec 100644
--- a/pkgs/by-name/we/werf/package.nix
+++ b/pkgs/by-name/we/werf/package.nix
@@ -10,18 +10,18 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "werf";
-  version = "3.14.0";
+  version = "3.17.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "werf";
     repo = "werf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wWBaLg7HcGSB7mSGf4JdrIb17MNh2RYkoFHY3iG4dF4=";
+    hash = "sha256-/pm+WYeiD3C/nEghKfw+evLPNIK8FPM9N58zP/0aVUs=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-Krw4efReYCZAF4nOtogtkcyaVr5IRLDSjLRnSpmK43I=";
+  vendorHash = "sha256-l8jTgDm1dRXoBJgXbY+LPmxLW/r/sMjdEKuEUsgorgQ=";
 
   strictDeps = true;
   nativeBuildInputs = [ installShellFiles ];
