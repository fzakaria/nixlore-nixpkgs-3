From: "Alp Mestanogullari" <alpmestan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] update the haskell taggy package to 0.1.3
Date: Sun, 11 Jan 2015 16:22:39 +0000
Message-ID: <5710.patch.e5c6bff61d1e@nixpkgs.nixlore.dev>
In-Reply-To: <5710@nixpkgs.nixlore.dev>
References: <5710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5710/commits/e5c6bff61d1e70202644f6639c649e661c825ad8
X-GitHub-Login: alpmestan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/haskell/taggy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/haskell/taggy/default.nix b/pkgs/development/libraries/haskell/taggy/default.nix
index d94a3b27f2c3..d456afbd65f0 100644
--- a/pkgs/development/libraries/haskell/taggy/default.nix
+++ b/pkgs/development/libraries/haskell/taggy/default.nix
@@ -6,8 +6,8 @@
 
 cabal.mkDerivation (self: {
   pname = "taggy";
-  version = "0.1.2";
-  sha256 = "0sj7da4yawfajyrd2gg2dxzgj5n99mdm5cz3bdhfipas4bb4216y";
+  version = "0.1.3";
+  sha256 = "18azsibsfjz4zj69dk4a3jrdw6zvd8n1gsd1ynd2hy7i9z168iw8";
   isLibrary = true;
   isExecutable = true;
   buildDepends = [
