From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-suite: 20261204-123625 -> 20261222-081007
Date: Wed, 23 Dec 2026 02:32:15 +0000
Message-ID: <606247.patch.0a46310688ed@nixpkgs.nixlore.dev>
In-Reply-To: <606247@nixpkgs.nixlore.dev>
References: <606247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606247/commits/0a46310688ed2c750dcdfe3748c55b89d1fa35b0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/open-suite/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/open-suite/package.nix b/pkgs/by-name/op/open-suite/package.nix
index 1d4d7ee25064..37b76a49f5a0 100644
--- a/pkgs/by-name/op/open-suite/package.nix
+++ b/pkgs/by-name/op/open-suite/package.nix
@@ -12,7 +12,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "open-suite";
-  version = "20261204-123625";
+  version = "20261222-081007";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "scottsturrock";
     repo = "open-suite";
     tag = finalAttrs.version;
-    hash = "sha256-642KI2eDadht19vPD42Bh0Roz3U+jTLPdPss0s18M+c=";
+    hash = "sha256-TAvjvvZiqAyBX8SFkpy+Fryfr0u8eEUJr9IjwcGrexc=";
   };
 
   nativeBuildInputs = [
