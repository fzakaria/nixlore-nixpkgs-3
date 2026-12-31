From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] godevccu: 0.15.0 -> 0.18.0
Date: Thu, 31 Dec 2026 04:27:17 +0000
Message-ID: <609707.patch.5312e5b00df2@nixpkgs.nixlore.dev>
In-Reply-To: <609707@nixpkgs.nixlore.dev>
References: <609707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609707/commits/5312e5b00df217db5ef2bbe93c80b978b2b0b7a5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231042717.FmSP6nz-r8a9knV03bSN2AFieEycRafGcsEUtn9aHZA@z>

---
 pkgs/by-name/go/godevccu/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/godevccu/package.nix b/pkgs/by-name/go/godevccu/package.nix
index ab869ca352e5..c05c401833ae 100644
--- a/pkgs/by-name/go/godevccu/package.nix
+++ b/pkgs/by-name/go/godevccu/package.nix
@@ -7,17 +7,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "godevccu";
-  version = "0.15.0";
+  version = "0.18.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "SukramJ";
     repo = "godevccu";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TlQ35eH+7lYmurHv/p1XlRMNkpOaDaIXX6/4M2lMVO8=";
+    hash = "sha256-yFxcbUz89Yqtl24UXlLpc36l74Uit/nQ4DqsJP3bxAc=";
   };
 
-  vendorHash = "sha256-xX+cl3EwBvAsJuZLR1Pv+gH2AsoICkKvKM9tco/QamA=";
+  vendorHash = "sha256-1yxgDtNidzx2YRXS/gdx64za+UW8/OgfhM9a2u+zyh4=";
 
   passthru.updateScript = nix-update-script { };
 
