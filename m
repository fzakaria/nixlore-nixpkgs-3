From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librelp: 1.15.0 -> 2.0.0
Date: Wed, 16 Dec 2026 06:22:02 +0000
Message-ID: <603077.patch.d234fcd4ba1b@nixpkgs.nixlore.dev>
In-Reply-To: <603077@nixpkgs.nixlore.dev>
References: <603077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603077/commits/d234fcd4ba1b4bc2c0c0df83654c6452987a91f9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librelp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/librelp/package.nix b/pkgs/by-name/li/librelp/package.nix
index 335cef474dfb..c3ae883ba9ea 100644
--- a/pkgs/by-name/li/librelp/package.nix
+++ b/pkgs/by-name/li/librelp/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "librelp";
-  version = "1.15.0";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "rsyslog";
     repo = "librelp";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-O/7rzB5tnVH9ujk2q7FD2+ovAaiJ7OJ+WeuHGV7UJI8=";
+    sha256 = "sha256-Tlts+6Q9qMe1c1Xc1ezONPOkgUnLaZi6W48MqNqJzX8=";
   };
 
   nativeBuildInputs = [
