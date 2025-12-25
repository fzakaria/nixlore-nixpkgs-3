From: "Noah Markert" <RamReso@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] candle: 11.2 -> 11.11
Date: Thu, 25 Dec 2025 12:58:01 +0000
Message-ID: <474093.patch.53d307af9ee3@nixpkgs.nixlore.dev>
In-Reply-To: <474093@nixpkgs.nixlore.dev>
References: <474093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474093/commits/53d307af9ee35a67287a4f8c892bdcc7ef210ff9
X-GitHub-Login: RamReso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Denvi/Candle/compare/v11.2...v11.11
---
 pkgs/by-name/ca/candle/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/candle/package.nix b/pkgs/by-name/ca/candle/package.nix
index 519a7a654a1e..9a450612720c 100644
--- a/pkgs/by-name/ca/candle/package.nix
+++ b/pkgs/by-name/ca/candle/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "candle";
-  version = "11.2";
+  version = "11.11";
 
   src = fetchFromGitHub {
     owner = "Denvi";
     repo = "Candle";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-WSy5ld5UiIycGO9VrcKij0YTdoP9wauFgYOMGR33xzY=";
+    sha256 = "sha256-lShUXMXsMHx5ufbZPVQWHmSygp3lwHdHJivlsRURf4Q=";
   };
 
   cmakeFlags = [ "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}/bin" ];
