From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] qca-swiss-army-knife: use 0 as unstable prefix instead of date
Date: Sun, 27 Dec 2026 00:34:18 +0000
Message-ID: <607829.patch.9970d4486754@nixpkgs.nixlore.dev>
In-Reply-To: <607829@nixpkgs.nixlore.dev>
References: <607829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607829/commits/9970d44867548adc2c298e7f02a01df10d95e2a9
X-GitHub-Login: Sigmanificient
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
