From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valijson: 1.1.4 -> 1.1.6
Date: Tue, 24 Nov 2026 12:11:19 +0000
Message-ID: <592544.patch.10849fba0d45@nixpkgs.nixlore.dev>
In-Reply-To: <592544@nixpkgs.nixlore.dev>
References: <592544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592544/commits/10849fba0d4579dcb12e46894e356736f9761560
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/valijson/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/va/valijson/package.nix b/pkgs/by-name/va/valijson/package.nix
index 7d9ca9cc4057..b08ee103a9de 100644
--- a/pkgs/by-name/va/valijson/package.nix
+++ b/pkgs/by-name/va/valijson/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "valijson";
-  version = "1.1.4";
+  version = "1.1.6";
 
   src = fetchFromGitHub {
     owner = "tristanpenman";
     repo = "valijson";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-LTOz7GWICeWKfQ05tUpqZoXL9IZPc7V4t9hgtSsrHAQ=";
+    hash = "sha256-wNSuCnaS5m7354cVApNDdvdMwuVmbsv0EgyxbaQzfPM=";
   };
 
   nativeBuildInputs = [
