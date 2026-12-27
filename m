From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cmctl: 2.6.2 -> 2.7.0
Date: Sun, 27 Dec 2026 21:03:20 +0000
Message-ID: <608215.patch.3a169f8fff9f@nixpkgs.nixlore.dev>
In-Reply-To: <608215@nixpkgs.nixlore.dev>
References: <608215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608215/commits/3a169f8fff9ff93994cf67ae6bf8447ba0935007
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cmctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cm/cmctl/package.nix b/pkgs/by-name/cm/cmctl/package.nix
index 40623b308107..6c4e442a1e8f 100644
--- a/pkgs/by-name/cm/cmctl/package.nix
+++ b/pkgs/by-name/cm/cmctl/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "cmctl";
-  version = "2.6.2";
+  version = "2.7.0";
 
   src = fetchFromGitHub {
     owner = "cert-manager";
     repo = "cmctl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Kf5b5wZpY2lLqyx6vm4I1j28ptZ1M2CXFQVjUfj7MVA=";
+    hash = "sha256-vazP9bNMXRyhXpCvzkVjEV26L5Y9KlG8O2SbbL918aw=";
   };
 
-  vendorHash = "sha256-wwNMjqPBLxs7A1/qmk8kuJy/hKHiGc6+IamMLvECqE0=";
+  vendorHash = "sha256-H98UBHKDJ3yW9ztUD8CnYPAbXiGi7aOXmu8XnuTrs78=";
 
   ldflags = [
     "-s"
