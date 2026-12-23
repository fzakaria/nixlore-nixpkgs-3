From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitolite: 3.6.15 -> 3.6.16
Date: Wed, 23 Dec 2026 00:58:37 +0000
Message-ID: <606229.patch.bbc9e709567b@nixpkgs.nixlore.dev>
In-Reply-To: <606229@nixpkgs.nixlore.dev>
References: <606229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606229/commits/bbc9e709567bff0671bba59c0f3903b6d0ab0c8b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitolite/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/gitolite/package.nix b/pkgs/by-name/gi/gitolite/package.nix
index 7a1d7ad20d55..d43244ff987b 100644
--- a/pkgs/by-name/gi/gitolite/package.nix
+++ b/pkgs/by-name/gi/gitolite/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gitolite";
-  version = "3.6.15";
+  version = "3.6.16";
 
   src = fetchFromCodeberg {
     owner = "sitaramc";
     repo = "gitolite";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TgpSP7s1iFbI2F9bZ0fEwYvl+qXggC9NjDUXejV+uJ0=";
+    hash = "sha256-opn0eEMTmmLkYBmvRZZZkkd+oq+/N1bGwVfJ314X/Hw=";
   };
 
   buildInputs = [
