From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] c-blosc2: 3.9.2 -> 3.10.0
Date: Thu, 31 Dec 2026 13:25:00 +0000
Message-ID: <609827.patch.8800345060a9@nixpkgs.nixlore.dev>
In-Reply-To: <609827@nixpkgs.nixlore.dev>
References: <609827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609827/commits/8800345060a936b1f5c3f4ff6a5180473199ba57
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231132500.xlCOKg404uR3_wbM7aquOlD_Z0ptElWSuy0o6xiu34E@z>

---
 pkgs/by-name/c-/c-blosc2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/c-/c-blosc2/package.nix b/pkgs/by-name/c-/c-blosc2/package.nix
index 4594f6c3fa0b..44d2016c2cfb 100644
--- a/pkgs/by-name/c-/c-blosc2/package.nix
+++ b/pkgs/by-name/c-/c-blosc2/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "c-blosc2";
-  version = "3.9.2";
+  version = "3.10.0";
 
   src = fetchFromGitHub {
     owner = "Blosc";
     repo = "c-blosc2";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-39lq88DZ7cv8LN4h+VrcUf1+by5kjnVC427ey8M+5+Y=";
+    sha256 = "sha256-HYV5gJb32I4VNt3fiYRFf8elsQRyVZr2oG2xq5Dx/nM=";
   };
 
   # https://github.com/NixOS/nixpkgs/issues/144170
