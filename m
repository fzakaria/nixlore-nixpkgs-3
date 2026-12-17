From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libphonenumber: 9.0.45 -> 9.0.46
Date: Thu, 17 Dec 2026 13:40:40 +0000
Message-ID: <603773.patch.1b4b31a442d8@nixpkgs.nixlore.dev>
In-Reply-To: <603773@nixpkgs.nixlore.dev>
References: <603773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603773/commits/1b4b31a442d8e8d0590b603a8e4708b3b69d1c1f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libphonenumber/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libphonenumber/package.nix b/pkgs/by-name/li/libphonenumber/package.nix
index 04ed2a4b2d1e..1000561eaadb 100644
--- a/pkgs/by-name/li/libphonenumber/package.nix
+++ b/pkgs/by-name/li/libphonenumber/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libphonenumber";
-  version = "9.0.45";
+  version = "9.0.46";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "libphonenumber";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9jLhLTUMJPVHPh4vM8WmRfq6O7Yi2ENVKW+q4C9/prE=";
+    hash = "sha256-ezwNEPDwpu20FZ7XfMtuRL2LZk6Hosds3T3TZnH81/0=";
   };
 
   patches = [
