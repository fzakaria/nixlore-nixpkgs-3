From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastmod: 0.4.4 -> 0.4.4-unstable-2026-12-11
Date: Sat, 26 Dec 2026 00:50:14 +0000
Message-ID: <607461.patch.3587010b98b6@nixpkgs.nixlore.dev>
In-Reply-To: <607461@nixpkgs.nixlore.dev>
References: <607461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607461/commits/3587010b98b63147b3ed32fb24bd358c16a21ee6
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226005014.Po2-KgG_fHo2xk_y9MsyS6ejO501wR3HGfOhoH5mRA8@z>

---
 pkgs/by-name/fa/fastmod/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fa/fastmod/package.nix b/pkgs/by-name/fa/fastmod/package.nix
index 45fd36b5211e..c45d34f11a8a 100644
--- a/pkgs/by-name/fa/fastmod/package.nix
+++ b/pkgs/by-name/fa/fastmod/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fastmod";
-  version = "0.4.4";
+  version = "0.4.4-unstable-2026-12-11";
 
   src = fetchFromGitHub {
     owner = "facebookincubator";
     repo = "fastmod";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-A/3vzfwaStoQ9gdNM8yjmL2J/pQjj6yb68WThiTF+1E=";
+    rev = "f38a9da7c4afac8b1835b03e1c4bde02e04b45f6";
+    hash = "sha256-F+7GxEEb5583vZlzuQWRF8hfqDx9tzKwItDYFcLxPHU=";
   };
 
-  cargoHash = "sha256-GpV7F0TQyIRowY8LqLTVuwJcRYyyu055+g7BmxT4TMQ=";
+  cargoHash = "sha256-exvk7Xv12UwK02AojMBhse2DrurVtQ1b4zmxEJxGKrw=";
 
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
     libiconv
