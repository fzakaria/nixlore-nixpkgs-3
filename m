From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsidplayfp: 3.2.0 -> 3.3.0
Date: Wed, 30 Dec 2026 03:53:02 +0000
Message-ID: <609262.patch.8601bcc07b30@nixpkgs.nixlore.dev>
In-Reply-To: <609262@nixpkgs.nixlore.dev>
References: <609262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609262/commits/8601bcc07b30c1a4b06337d56c3c3d55049b5e16
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsidplayfp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libsidplayfp/package.nix b/pkgs/by-name/li/libsidplayfp/package.nix
index 68318da53370..a573ca0a5ebe 100644
--- a/pkgs/by-name/li/libsidplayfp/package.nix
+++ b/pkgs/by-name/li/libsidplayfp/package.nix
@@ -20,14 +20,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libsidplayfp";
-  version = "3.2.0";
+  version = "3.3.0";
 
   src = fetchFromGitHub {
     owner = "libsidplayfp";
     repo = "libsidplayfp";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-dzzcpnrrxxSvdKzpBnJbfHwbsqs/v60k7O1WvZlnofA=";
+    hash = "sha256-GkC1uTKFapOEiXOvmgjKVto87wGdbgoq3jDAhd32SPQ=";
   };
 
   outputs = [
