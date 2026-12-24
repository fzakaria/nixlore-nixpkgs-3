From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] hydra: 0-unstable-2026-12-16 -> 0-unstable-2026-12-21
Date: Thu, 24 Dec 2026 09:41:24 +0000
Message-ID: <606832.patch.6ecb4f0d2c97@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/6ecb4f0d2c97382b87fa8d034301f6010cfc5023
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/NixOS/hydra/compare/7d84cd6c18236da86f8d64107f1d253a37f54f34...c99e487b269b2a80888a228e0f8bf8e645f19e96

Assisted-by: OpenCode (mistral-5-flash)
(cherry picked from commit 554a0a80325ce4baa1af11b6925dbacdd9bfdc0d)
---
 pkgs/by-name/hy/hydra/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hy/hydra/package.nix b/pkgs/by-name/hy/hydra/package.nix
index aa5c71d9679e..26e2444686b1 100644
--- a/pkgs/by-name/hy/hydra/package.nix
+++ b/pkgs/by-name/hy/hydra/package.nix
@@ -27,13 +27,13 @@ let
   # Keep in sync with the nix input of https://github.com/NixOS/hydra/blob/master/flake.nix
   nixComponents = nixVersions.nixComponents_2_36;
 
-  version = "0-unstable-2026-12-16";
+  version = "0-unstable-2026-12-21";
 
   src = fetchFromGitHub {
     owner = "NixOS";
     repo = "hydra";
-    rev = "7d84cd6c18236da86f8d64107f1d253a37f54f34";
-    hash = "sha256-jR7ElrnnZG9tUQEm7gUh3pXuw6dp5qFGoQ2dC2cWxOU=";
+    rev = "c99e487b269b2a80888a228e0f8bf8e645f19e96";
+    hash = "sha256-71V3yll9ALOtg/WFa3YdVcPLq+uG6Q1D/Dum08Bdms4=";
   };
 
   # Which programs each of Hydra's programs runs, as `HYDRA_PROGRAM_<NAME>` variables.
