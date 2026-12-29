From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fast-array-utils: 1.6.0 -> 1.7.0
Date: Tue, 29 Dec 2026 13:58:57 +0000
Message-ID: <608941.patch.e20e621cf14d@nixpkgs.nixlore.dev>
In-Reply-To: <608941@nixpkgs.nixlore.dev>
References: <608941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608941/commits/e20e621cf14ddf46d3c9828b1b9afba55add93a4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fast-array-utils/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fast-array-utils/default.nix b/pkgs/development/python-modules/fast-array-utils/default.nix
index 1e5a90badf48..0a5dd4e3c2ba 100644
--- a/pkgs/development/python-modules/fast-array-utils/default.nix
+++ b/pkgs/development/python-modules/fast-array-utils/default.nix
@@ -34,14 +34,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fast-array-utils";
-  version = "1.6.0";
+  version = "1.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scverse";
     repo = "fast-array-utils";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-STsaA92UJN590tAcTxbmcbPKmfVxx5KyFXopBBqrMv4=";
+    hash = "sha256-6yL1Hr9pbWJ3YkvrCZdnzgNR/VVmrVayo+Q8OfaHPbA=";
   };
 
   # hatch-min-requirements tries to talk to PyPI by default. See https://github.com/tlambert03/hatch-min-requirements?tab=readme-ov-file#environment-variables.
