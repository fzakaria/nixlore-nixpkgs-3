From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] qcom-diag: fix version date
Date: Thu, 21 May 2026 14:28:26 +0000
Message-ID: <522675.patch.a5e3e5bbe324@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/a5e3e5bbe324074bb1c24ad91517b20837b65340
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linux-msm/diag/commit/23c12c167e93215853af4e59c021551767f6fec8 was made at 2026-07-09
---
 pkgs/by-name/qc/qcom-diag/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/qc/qcom-diag/package.nix b/pkgs/by-name/qc/qcom-diag/package.nix
index 862f722b4530..0a91534a118d 100644
--- a/pkgs/by-name/qc/qcom-diag/package.nix
+++ b/pkgs/by-name/qc/qcom-diag/package.nix
@@ -9,7 +9,7 @@
 }:
 stdenv.mkDerivation {
   pname = "qcom-diag";
-  version = "unstable-2026-04-18";
+  version = "unstable-2026-07-09";
 
   src = fetchFromGitHub {
     owner = "linux-msm";
