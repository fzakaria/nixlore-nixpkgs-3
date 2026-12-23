From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moor: 2.19.9 -> 2.20.0
Date: Wed, 23 Dec 2026 23:08:36 +0000
Message-ID: <606689.patch.3b21147ac012@nixpkgs.nixlore.dev>
In-Reply-To: <606689@nixpkgs.nixlore.dev>
References: <606689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606689/commits/3b21147ac0126fc981c0cf8186551a5774bbbb72
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223230836.86TOiR5n-GNQP33SrGKFLqbeJsfMHGekbrfbowy6lcM@z>

---
 pkgs/by-name/mo/moor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/moor/package.nix b/pkgs/by-name/mo/moor/package.nix
index c350cd8a20e3..b56e3ffbfac9 100644
--- a/pkgs/by-name/mo/moor/package.nix
+++ b/pkgs/by-name/mo/moor/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "moor";
-  version = "2.19.9";
+  version = "2.20.0";
 
   src = fetchFromGitHub {
     owner = "walles";
     repo = "moor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xZ6DcKtA5J+Pckc19aTkb4HFmjw/Lw2c9xADcmHFlJ4=";
+    hash = "sha256-AWklAUQQB0oN162610V68nv6NykNJgSzW/lCZLAszDo=";
   };
 
-  vendorHash = "sha256-T+tkyhe3H84alPCcbtJ4h3CyyeDCaZCCOvPHkGgV8ds=";
+  vendorHash = "sha256-4FTVhFvzoUGLeyznu9xQW7C+XAs98faWRX+xDcMvWhk=";
 
   nativeBuildInputs = [ installShellFiles ];
 
