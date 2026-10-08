From: "Piyush Raj" <hello@piyushraj.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] cef-binary: add _0x48piraj to maintainers
Date: Thu, 08 Oct 2026 22:13:21 +0000
Message-ID: <571896.patch.9fe2be79933d@nixpkgs.nixlore.dev>
In-Reply-To: <571896@nixpkgs.nixlore.dev>
References: <571896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571896/commits/9fe2be79933ddf0d74c01de3eb4031e9bc3e4167
X-GitHub-Login: 0x48piraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/cef-binary/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ce/cef-binary/package.nix b/pkgs/by-name/ce/cef-binary/package.nix
index 38aa50342b71..0d8db5c3ffde 100644
--- a/pkgs/by-name/ce/cef-binary/package.nix
+++ b/pkgs/by-name/ce/cef-binary/package.nix
@@ -123,7 +123,10 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Simple framework for embedding Chromium-based browsers in other applications";
     homepage = "https://cef-builds.spotifycdn.com/index.html";
-    maintainers = with lib.maintainers; [ puffnfresh ];
+    maintainers = with lib.maintainers; [
+      puffnfresh
+      _0x48piraj
+    ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.bsd3;
     platforms = builtins.attrNames srcHashes;
