From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tfswitch: 1.21.0 -> 1.22.0
Date: Sat, 19 Dec 2026 12:57:49 +0000
Message-ID: <604639.patch.cf9f775ad520@nixpkgs.nixlore.dev>
In-Reply-To: <604639@nixpkgs.nixlore.dev>
References: <604639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604639/commits/cf9f775ad520655d5bce6329abf3c1addbf4fda5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tf/tfswitch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tf/tfswitch/package.nix b/pkgs/by-name/tf/tfswitch/package.nix
index d38c46148450..45b7984d54c7 100644
--- a/pkgs/by-name/tf/tfswitch/package.nix
+++ b/pkgs/by-name/tf/tfswitch/package.nix
@@ -5,16 +5,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "tfswitch";
-  version = "1.21.0";
+  version = "1.22.0";
 
   src = fetchFromGitHub {
     owner = "warrensbox";
     repo = "terraform-switcher";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-gMn2weXa0qZxqaEKOfSey9vNUifYyhFUvulegQT54lE=";
+    sha256 = "sha256-8G34C3Vd8Jc3i/dYBdcEsx5cvJVyBQa8YcGOo4nvvzk=";
   };
 
-  vendorHash = "sha256-hzZub1Clo+VKLFktLce0shSmp6J9fBWP+DiyBjOTYps=";
+  vendorHash = "sha256-ksCqKLylW8v/errJHNinUJYEYF/oemylibdf995GCtk=";
 
   # Disable tests since it requires network access and relies on the
   # presence of release.hashicorp.com
