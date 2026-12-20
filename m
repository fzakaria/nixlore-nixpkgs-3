From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libyang: 6.4.13 -> 6.5.2
Date: Sun, 20 Dec 2026 10:29:51 +0000
Message-ID: <605021.patch.273876446b9c@nixpkgs.nixlore.dev>
In-Reply-To: <605021@nixpkgs.nixlore.dev>
References: <605021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605021/commits/273876446b9c572bfd6f8645053d0d301394078b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libyang/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libyang/package.nix b/pkgs/by-name/li/libyang/package.nix
index 225d4a9ff0dc..d6cafe9b0279 100644
--- a/pkgs/by-name/li/libyang/package.nix
+++ b/pkgs/by-name/li/libyang/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libyang";
-  version = "6.4.13";
+  version = "6.5.2";
 
   src = fetchFromGitHub {
     owner = "CESNET";
     repo = "libyang";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-kykfPU7tGkPY2nYKGDDiOwKpheNvsnDST9bX7nCpKzM=";
+    hash = "sha256-mqDXfMvP7B3rM1YvxO2zp01j3VX/oeWC1KRa8bCE/xM=";
   };
 
   outputs = [
