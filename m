From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/72] rPackages.SeqArray: fix build
Date: Sat, 05 Dec 2026 20:28:31 +0000
Message-ID: <598093.patch.96367f239035@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/96367f2390354323e16af6b62edfe7b29d05dccb
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202831.o599axE5ArqrO3T0ouAECgbZ1rbry_vVSckbTnXDzx4@z>

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 2c203ee4411e..349d969ec5ad 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1368,6 +1368,7 @@ let
     SLmetrics = [ pkgs.zlib ];
     SPARSEMODr = [ pkgs.gsl ];
     SemiCompRisks = [ pkgs.gsl ];
+    SeqArray = [ pkgs.zlib ];
     ShortRead = [ pkgs.zlib ];
     Signac = [ pkgs.zlib ];
     SuperGauss = [ pkgs.fftw ];
