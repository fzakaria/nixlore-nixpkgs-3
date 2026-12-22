From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tevent: 0.17.2 -> 0.17.4
Date: Tue, 22 Dec 2026 05:30:38 +0000
Message-ID: <605862.patch.b1b67ac53018@nixpkgs.nixlore.dev>
In-Reply-To: <605862@nixpkgs.nixlore.dev>
References: <605862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605862/commits/b1b67ac5301839bcc56ea7873ba10ba179401d67
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tevent/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/tevent/package.nix b/pkgs/by-name/te/tevent/package.nix
index b0a064d39480..9a3dd5db9b14 100644
--- a/pkgs/by-name/te/tevent/package.nix
+++ b/pkgs/by-name/te/tevent/package.nix
@@ -18,11 +18,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tevent";
-  version = "0.17.2";
+  version = "0.17.4";
 
   src = fetchurl {
     url = "mirror://samba/tevent/tevent-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-5TsawojQF9Zt3gRxzUKagGFo7PBxedfwGVcten4F8NY=";
+    sha256 = "sha256-/+Xv8Ewm+6T3EJQmNaTlIPkADJbPGtDHyrFqUW2TyFI=";
   };
 
   nativeBuildInputs = [
