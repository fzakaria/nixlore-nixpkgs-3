From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/21] libgit2: 1.9.7 -> 1.9.8
Date: Sat, 19 Dec 2026 12:59:37 +0000
Message-ID: <604643.patch.8d24ae555630@nixpkgs.nixlore.dev>
In-Reply-To: <604643@nixpkgs.nixlore.dev>
References: <604643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604643/commits/8d24ae55563099434b5f31d71b4f8ddaa1b3f85c
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219125937.SvAg40-t3ecR1psTRACaZ4tt9qGp3lAPYnX7-7bIUsk@z>

(cherry picked from commit 55788ad19425405caf071aad277cb06d81485aa8)
---
 pkgs/by-name/li/libgit2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libgit2/package.nix b/pkgs/by-name/li/libgit2/package.nix
index f6fec301ef4a..43699c1c4eed 100644
--- a/pkgs/by-name/li/libgit2/package.nix
+++ b/pkgs/by-name/li/libgit2/package.nix
@@ -23,7 +23,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libgit2";
-  version = "1.9.7";
+  version = "1.9.8";
   # also check the following packages for updates: python3Packages.pygit2 and libgit2-glib
 
   outputs = [
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "libgit2";
     repo = "libgit2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kBQqTxMIWMCZJA1SuxVb29Y7k+V1Y2qVR2EntoY4FUo=";
+    hash = "sha256-pDXdd2raiwBAxtG78WiuYn5nYw9FVkzjRLvZE5RtJCw=";
   };
 
   cmakeFlags = [
