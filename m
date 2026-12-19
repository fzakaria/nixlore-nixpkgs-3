From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbrf: fix version
Date: Sat, 19 Dec 2026 02:06:40 +0000
Message-ID: <604478.patch.2e4f9b1b7029@nixpkgs.nixlore.dev>
In-Reply-To: <604478@nixpkgs.nixlore.dev>
References: <604478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604478/commits/2e4f9b1b7029557a83dd216c69f1259274c5d773
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openbrf/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openbrf/package.nix b/pkgs/by-name/op/openbrf/package.nix
index cd881f745853..d8bdbfc5bd0d 100644
--- a/pkgs/by-name/op/openbrf/package.nix
+++ b/pkgs/by-name/op/openbrf/package.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation {
   pname = "openbrf";
-  version = "unstable-2016-01-09";
+  version = "0-unstable-2016-01-09";
 
   src = fetchFromGitHub {
     owner = "cfcohen";
