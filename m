From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] qca-swiss-army-knife: use 0 as unstable prefix instead of date
Date: Fri, 18 Dec 2026 23:03:24 +0000
Message-ID: <604439.patch.60bbfe453811@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/60bbfe453811eb6ea6e93a61d5d517031f84d942
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qc/qca-swiss-army-knife/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/qc/qca-swiss-army-knife/package.nix b/pkgs/by-name/qc/qca-swiss-army-knife/package.nix
index d3dc2c6a5d2f..0bfb3324ffc8 100644
--- a/pkgs/by-name/qc/qca-swiss-army-knife/package.nix
+++ b/pkgs/by-name/qc/qca-swiss-army-knife/package.nix
@@ -12,7 +12,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qca-swiss-army-knife";
-  version = "20130108-unstable-2026-12-13";
+  version = "0-unstable-2026-12-13";
 
   src = fetchFromGitHub {
     owner = "qualcomm";
