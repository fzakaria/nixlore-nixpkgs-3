From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librelp: 2.0.0 -> 2.0.1
Date: Mon, 28 Dec 2026 05:27:29 +0000
Message-ID: <608355.patch.a7a57c568ec5@nixpkgs.nixlore.dev>
In-Reply-To: <608355@nixpkgs.nixlore.dev>
References: <608355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608355/commits/a7a57c568ec500c6dafe4776d995cb12c0b0c01f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librelp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/librelp/package.nix b/pkgs/by-name/li/librelp/package.nix
index c3ae883ba9ea..041aeaa16b21 100644
--- a/pkgs/by-name/li/librelp/package.nix
+++ b/pkgs/by-name/li/librelp/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "librelp";
-  version = "2.0.0";
+  version = "2.0.1";
 
   src = fetchFromGitHub {
     owner = "rsyslog";
     repo = "librelp";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-Tlts+6Q9qMe1c1Xc1ezONPOkgUnLaZi6W48MqNqJzX8=";
+    sha256 = "sha256-Nde2YFcRsxJcwaW1E/M8kGcGcQ4jkG1JmeuU4DZaTuc=";
   };
 
   nativeBuildInputs = [
