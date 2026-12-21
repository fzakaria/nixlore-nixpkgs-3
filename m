From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dexter: 0.8.1 -> 0.8.2
Date: Mon, 21 Dec 2026 15:24:04 +0000
Message-ID: <605580.patch.6122665a8376@nixpkgs.nixlore.dev>
In-Reply-To: <605580@nixpkgs.nixlore.dev>
References: <605580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605580/commits/6122665a8376dc50415142df8b7b1c1fe1e7f028
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/dexter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/dexter/package.nix b/pkgs/by-name/de/dexter/package.nix
index 315989ec064a..eba7705e9c6d 100644
--- a/pkgs/by-name/de/dexter/package.nix
+++ b/pkgs/by-name/de/dexter/package.nix
@@ -11,7 +11,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "dexter";
-  version = "0.8.1";
+  version = "0.8.2";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -20,7 +20,7 @@ buildGoModule (finalAttrs: {
     owner = "remoteoss";
     repo = "dexter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gDW7CiHO/MHpKXVaXXWm8oecFYVQJjglaKYRhC4P7X4=";
+    hash = "sha256-XFcFH/kF+3D2zIu2xkagaV+0Q4kJMU8k9NwcCcpInOQ=";
   };
 
   vendorHash = "sha256-HETWmlMx0bUp33z398IgRKgdiDSmxxqY2LHyk06+IpA=";
