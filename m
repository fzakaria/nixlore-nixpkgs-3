From: "yvnth" <yashupress@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] miru: 0.16.0 -> 0.17.0
Date: Sun, 20 Dec 2026 13:59:06 +0000
Message-ID: <605071.patch.96baaedb7b44@nixpkgs.nixlore.dev>
In-Reply-To: <605071@nixpkgs.nixlore.dev>
References: <605071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605071/commits/96baaedb7b449e1bbf32757f160a3df3b6c893c6
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/miru/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/miru/package.nix b/pkgs/by-name/mi/miru/package.nix
index 1e18492ff8b9..03a43a9365c1 100644
--- a/pkgs/by-name/mi/miru/package.nix
+++ b/pkgs/by-name/mi/miru/package.nix
@@ -17,7 +17,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "miru";
-  version = "0.16.0";
+  version = "0.17.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "Vaishnav-Sabari-Girish";
     repo = "miru";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DqGN2XaiI1bCWYdBrELJpnCpvndvoBTRj22CYvQZ6Hk=";
+    hash = "sha256-z13mCb/nRJh9YbHplZGvzClZUbjzmW7s+Yz5QGPMqOY=";
   };
 
   nativeBuildInputs = [
