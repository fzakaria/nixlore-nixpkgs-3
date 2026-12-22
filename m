From: "offlineartisan" <nick@offlineartisan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wavelib: 0-unstable-2025-12-12 -> 0-unstable-2026-12-22
Date: Tue, 22 Dec 2026 19:20:23 +0000
Message-ID: <606076.patch.ae87c6bcc402@nixpkgs.nixlore.dev>
In-Reply-To: <606076@nixpkgs.nixlore.dev>
References: <606076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606076/commits/ae87c6bcc40283fe3e47134a4baa9f78734faf27
X-GitHub-Login: offlineartisan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini Neon)
---
 pkgs/by-name/wa/wavelib/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wavelib/package.nix b/pkgs/by-name/wa/wavelib/package.nix
index 01d458c9ac6a..a3e198d70262 100644
--- a/pkgs/by-name/wa/wavelib/package.nix
+++ b/pkgs/by-name/wa/wavelib/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation {
   pname = "wavelib";
-  version = "0-unstable-2025-12-12";
+  version = "0-unstable-2026-12-22";
 
   src = fetchFromGitHub {
     owner = "rafat";
     repo = "wavelib";
-    rev = "7f61bf592f3c470b2a7d8199431fde821d7253ac";
-    hash = "sha256-M8HnyZ/ARnF7D7GuTx7vhuaJtpQVl5sV2qBe0LBynW4=";
+    rev = "47adc9d8606d537b5e79da198dd9319f876d0147";
+    hash = "sha256-y8dvpObX2Z65PrPTuF4aGZvDO1MS6uWHp01HvCV+P/s=";
   };
 
   nativeBuildInputs = [ cmake ];
