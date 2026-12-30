From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdatachannel: 0.25.0 -> 0.25.1
Date: Wed, 30 Dec 2026 22:32:42 +0000
Message-ID: <609593.patch.7de232c342fa@nixpkgs.nixlore.dev>
In-Reply-To: <609593@nixpkgs.nixlore.dev>
References: <609593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609593/commits/7de232c342fa4ac96e20402d0da401d32815e48e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdatachannel/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libdatachannel/package.nix b/pkgs/by-name/li/libdatachannel/package.nix
index 4afbd804e92a..6558adb11094 100644
--- a/pkgs/by-name/li/libdatachannel/package.nix
+++ b/pkgs/by-name/li/libdatachannel/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libdatachannel";
-  version = "0.25.0";
+  version = "0.25.1";
 
   src = fetchFromGitHub {
     owner = "paullouisageneau";
     repo = "libdatachannel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DIxQ/734zcLiZr435m326vhKXd1/ivbXPX8zzIO72N8=";
+    hash = "sha256-tApVZIbTHCbn6UR0nVV+5tAhuTK+qtPAFLI3DbCqT5M=";
   };
 
   outputs = [
