From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librime: 1.18.0 -> 1.19.0
Date: Sat, 19 Dec 2026 20:10:29 +0000
Message-ID: <604785.patch.bf66ebb1468d@nixpkgs.nixlore.dev>
In-Reply-To: <604785@nixpkgs.nixlore.dev>
References: <604785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604785/commits/bf66ebb1468dedccd9f1c8658d3c51f966e2f8fa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librime/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/librime/package.nix b/pkgs/by-name/li/librime/package.nix
index 999adddd3fb5..522d731fd642 100644
--- a/pkgs/by-name/li/librime/package.nix
+++ b/pkgs/by-name/li/librime/package.nix
@@ -30,13 +30,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "librime";
-  version = "1.18.0";
+  version = "1.19.0";
 
   src = fetchFromGitHub {
     owner = "rime";
     repo = "librime";
     rev = finalAttrs.version;
-    hash = "sha256-pMnGuDT6EHyipBZnFYk+FUnoDp7VbtWTholnRV1jnnA=";
+    hash = "sha256-eAnllEihZVmikpXMb3R9UEKEiRCV/XWCxwKxeJAOrJs=";
     fetchSubmodules = true;
   };
 
