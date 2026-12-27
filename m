From: "Daneo Van Overloop" <7900887+daneov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] p2pool: v4.18.1 -> v4.19
Date: Sun, 27 Dec 2026 14:25:01 +0000
Message-ID: <608071.patch.d4c192800d1d@nixpkgs.nixlore.dev>
In-Reply-To: <608071@nixpkgs.nixlore.dev>
References: <608071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608071/commits/d4c192800d1dc4cfd8a55d2f1538f197b36ffab5
X-GitHub-Login: daneov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/SChernykh/p2pool/releases/tag/v4.19
for the release notes.
---
 pkgs/by-name/p2/p2pool/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/p2/p2pool/package.nix b/pkgs/by-name/p2/p2pool/package.nix
index 214f9d9fcb59..04e1beabc2ef 100644
--- a/pkgs/by-name/p2/p2pool/package.nix
+++ b/pkgs/by-name/p2/p2pool/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "p2pool";
-  version = "4.18.1";
+  version = "4.19";
 
   src = fetchFromGitHub {
     owner = "SChernykh";
     repo = "p2pool";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-4YMcQS+94seDI0abUGmNalhqA+08Gu5VYuxKYokbVuQ=";
+    hash = "sha256-naos+k1Lg1odApXk9jm8KuY7D567tR8+6zJSYW0URBc=";
     fetchSubmodules = true;
   };
 
